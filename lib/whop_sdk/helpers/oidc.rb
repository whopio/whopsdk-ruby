# frozen_string_literal: true

require "json"
require "net/http"
require "time"
require "timeout"
require "uri"

module WhopSDK
  module Helpers
    # Authenticates the client with your cloud provider's OIDC identity token instead of an API key.
    #
    #   oidc = WhopSDK::Helpers::Oidc
    #   whop = Whop_sdk::Client.new(
    #     token: oidc.token_provider(
    #       role_id: "aurl_xxxxxxxxxxxxx",
    #       identity_token: -> { oidc.github_actions_identity_token }
    #     )
    #   )
    #
    # Before each request the client asks the provider for an access token. The provider exchanges an
    # identity token for a short-lived one at the API the client itself uses, reuses it until a random
    # point two to ten minutes before it expires, so processes started together don't renew together,
    # and then exchanges a fresh identity token on a background thread. Requests keep the current token
    # while it has more than 30 seconds left, so only a request without one waits for the exchange. A
    # renewal, identity token included, fails after 30 seconds. A failed renewal is tried again after a
    # backoff; once no valid token remains, requests raise the failure without exchanging until its
    # +retry_at+.
    #
    # It uses only the standard library, never generated client code, so it survives the client
    # being regenerated.
    module Oidc
      DEFAULT_AUDIENCE = "https://api.whop.com"
      DEFAULT_BASE_URL = "https://api.whop.com/api/v1"
      GRANT_TYPE = "urn:ietf:params:oauth:grant-type:token-exchange"
      ID_TOKEN_TYPE = "urn:ietf:params:oauth:token-type:id_token"
      HTTP_TIMEOUT_SECONDS = 10
      RENEWAL_TIMEOUT_SECONDS = 30
      RENEW_BEFORE_EXPIRY_SECONDS = (120.0..600.0)
      UNUSABLE_BEFORE_EXPIRY_SECONDS = 30
      FIRST_BACKOFF_SECONDS = 2
      MAX_BACKOFF_SECONDS = 60
      BACKOFF_JITTER = (0.9..1.1)
      GOOGLE_METADATA_IDENTITY_URL =
        "http://metadata.google.internal/computeMetadata/v1/instance/service-accounts/default/identity"

      # The exchange or the identity token request failed. +code+ is the API's error code when it sent
      # one. On every error a client's request raises, +retry_at+ is the Time of the next exchange: the
      # API's Retry-After or RateLimit-Reset, up to a minute, or otherwise 2 seconds, doubling with each
      # failure in a row up to a minute, give or take 10%.
      class Error < StandardError
        attr_reader :status, :code, :retry_at

        def initialize(message, status: nil, code: nil, retry_at: nil)
          super(message)
          @status = status
          @code = code
          @retry_at = retry_at
        end
      end

      # Their times are {monotonic_now}'s.
      Grant = Struct.new(:access_token, :renew_at, :usable_until)
      Failure = Struct.new(:error, :cause, :retry_at, :backoff)
      private_constant :Grant, :Failure

      # The client's +token+ for a workload with an OIDC identity token, from {Oidc.token_provider}.
      class TokenProvider
        def initialize(role_id:, identity_token:)
          raise Error, "Pass the role to assume as role_id." if role_id.to_s.empty?
          raise Error, "Pass identity_token something to call for a fresh identity token, such as a lambda." unless identity_token.respond_to?(:call)

          @role_id = role_id
          @identity_token = identity_token
          @lock = Mutex.new
          @tokens = {}
        end

        # The renewing token for a client of the API at +base_url+. Clients of the same API share one.
        # @api private
        def for_client(base_url)
          @lock.synchronize do
            @tokens[base_url.to_s.chomp("/")] ||= RenewingToken.new do
              Oidc.exchange(role_id: @role_id, identity_token: @identity_token, base_url: base_url)
            end
          end
        end

        def inspect
          "#<#{self.class.name} @role_id=#{@role_id.inspect}>"
        end
      end

      # One API's access token, renewed by the block, which exchanges an identity token for a grant.
      # @api private
      class RenewingToken
        def initialize(&exchange)
          @exchange = exchange
          @lock = Mutex.new
        end

        def inspect
          "#<#{self.class.name}>"
        end

        def auth_headers
          { "Authorization" => "Bearer #{access_token}" }
        end

        def access_token
          outcome = @lock.synchronize do
            now = Oidc.monotonic_now
            return @grant.access_token if @grant && now < @grant.renew_at

            backing_off = @failure && now < @failure.retry_at
            usable = usable?
            # A process forked during a renewal has none of its threads.
            @renewal = start_renewal(usable) unless backing_off || @renewal&.alive?
            return @grant.access_token if usable

            backing_off ? @failure : @renewal
          end
          outcome = outcome.value if outcome.is_a?(Thread)
          return access_token if outcome == :outdated

          # A copy, because Ruby keeps the backtrace of an error's first raise.
          raise outcome.error.dup, cause: outcome.cause if outcome.is_a?(Failure)

          outcome.access_token
        end

        private

        def usable? = !@grant.nil? && Oidc.monotonic_now < @grant.usable_until

        # Whether a renewal that began with a usable token ended with an expired one. The deadline is too
        # short for that unless the process was frozen meanwhile, so the renewal's error or token is out
        # of date, and callers exchange again.
        def outdated?(began_usable)
          began_usable && Oidc.monotonic_now >= @grant.usable_until + UNUSABLE_BEFORE_EXPIRY_SECONDS
        end

        def start_renewal(began_usable)
          Thread.new do
            Thread.current.report_on_exception = false
            Thread.current.name = "whop-oidc-renewal"
            renew(began_usable)
          end
        end

        def renew(began_usable)
          grant = Timeout.timeout(RENEWAL_TIMEOUT_SECONDS, nil, "The token renewal timed out after #{RENEWAL_TIMEOUT_SECONDS} seconds.", &@exchange)
          @lock.synchronize do
            @renewal = nil
            @failure = nil
            @grant = grant
            outdated?(began_usable) ? :outdated : grant
          end
        rescue StandardError, ScriptError => e
          @lock.synchronize do
            @renewal = nil
            next :outdated if outdated?(began_usable)

            @failure = failure(e)
          end
        end

        def failure(error)
          backoff = @failure ? [@failure.backoff * 2, MAX_BACKOFF_SECONDS].min : FIRST_BACKOFF_SECONDS
          ours = error.is_a?(Error)
          wait = (error.retry_at - Time.now if ours && error.retry_at) || (backoff * rand(BACKOFF_JITTER))
          raised = Error.new(error.message, status: (error.status if ours), code: (error.code if ours), retry_at: Time.now + wait)
          Failure.new(raised, ours ? error.cause : error, Oidc.monotonic_now + wait, backoff)
        end
      end
      private_constant :RenewingToken

      # A +token+ for the client that exchanges your provider's identity token for a Whop access token,
      # and renews it before it expires. +role_id+ is the role to assume, prefixed aurl_; a trust linked
      # to it must accept the identity token. +identity_token+ is called for a fresh identity token
      # before every exchange, on a background thread, and is interrupted once a renewal has taken 30
      # seconds. The exchange goes to the API the client itself uses.
      def self.token_provider(role_id:, identity_token:)
        TokenProvider.new(role_id: role_id, identity_token: identity_token)
      end

      # Exchanges an identity token for an access token that assumes +role_id+ (prefixed aurl_), and
      # returns the access token. +identity_token+ is the token from your provider, or anything that
      # responds to +call+ and returns one. Pass +base_url+ for another environment, for example
      # https://sandbox-api.whop.com/api/v1, and +expires_at+ (a Time) for an expiry other than an hour.
      #
      # @deprecated Use {token_provider}, which renews the token and follows the client's environment. A
      #   client built with this token fails once it expires.
      def self.access_token(role_id:, identity_token:, base_url: DEFAULT_BASE_URL, expires_at: nil)
        warn("WhopSDK::Helpers::Oidc.access_token is deprecated: pass the client WhopSDK::Helpers::Oidc.token_provider, which renews the token.", uplevel: 1, category: :deprecated)
        raise Error, "Pass the role to assume as role_id." if role_id.to_s.empty?

        exchange(role_id: role_id, identity_token: identity_token, base_url: base_url, expires_at: expires_at).access_token
      end

      # The client's auth provider for a +token+ that is a {TokenProvider}, which it asks before each
      # request; nil for a token to send as it is.
      # @api private
      def self.auth_provider(token, base_url)
        token.for_client(base_url) if token.is_a?(TokenProvider)
      end

      # @api private
      def self.exchange(role_id:, identity_token:, base_url:, expires_at: nil)
        subject_token = identity_token.respond_to?(:call) ? identity_token.call : identity_token
        body = {
          grant_type: GRANT_TYPE,
          subject_token_type: ID_TOKEN_TYPE,
          subject_token: subject_token,
          role_id: role_id,
          expires_at: expires_at&.getutc&.iso8601
        }.compact

        uri = URI("#{base_url.to_s.chomp("/")}/access_tokens/exchange")
        sent_at = monotonic_now
        response = request(uri, Net::HTTP::Post.new(uri, "Content-Type" => "application/json").tap { _1.body = JSON.generate(body) })
        payload = parse(response.body)

        unless response.is_a?(Net::HTTPSuccess)
          error = payload["error"].is_a?(Hash) ? payload["error"] : {}
          raise Error.new(error["message"] || "The token exchange failed with #{response.code}.", status: response.code.to_i, code: error["code"], retry_at: retry_hint(response))
        end

        access_token = payload["access_token"]
        raise Error.new("The token exchange returned no access token.", status: response.code.to_i) unless access_token.is_a?(String)

        grant(access_token, sent_at, payload["expires_in"].to_f)
      end

      def self.grant(access_token, sent_at, lifetime)
        expires_at = sent_at + lifetime
        Grant.new(access_token, expires_at - [rand(RENEW_BEFORE_EXPIRY_SECONDS), lifetime / 2].min, expires_at - UNUSABLE_BEFORE_EXPIRY_SECONDS)
      end
      private_class_method :grant

      def self.retry_hint(response)
        now = Time.now
        wait = [retry_after(response["Retry-After"], now), response["RateLimit-Reset"].to_i - now.to_f].find { |seconds| seconds&.positive? }
        now + [wait, MAX_BACKOFF_SECONDS].min if wait
      end
      private_class_method :retry_hint

      def self.retry_after(value, now)
        Integer(value, 10, exception: false) || (Time.httpdate(value) - now) if value
      rescue ArgumentError
        nil
      end
      private_class_method :retry_after

      # @api private
      def self.monotonic_now
        Process.clock_gettime(Process::CLOCK_MONOTONIC)
      end

      # Reads the job's identity token from GitHub Actions. The job needs permissions: id-token: write.
      def self.github_actions_identity_token(audience: DEFAULT_AUDIENCE)
        request_url = ENV.fetch("ACTIONS_ID_TOKEN_REQUEST_URL", "")
        request_token = ENV.fetch("ACTIONS_ID_TOKEN_REQUEST_TOKEN", "")
        raise Error, "GitHub Actions did not provide an identity token. Give the job permissions: id-token: write." if request_url.empty? || request_token.empty?

        uri = URI(request_url)
        uri.query = URI.encode_www_form(URI.decode_www_form(uri.query.to_s).to_h.merge("audience" => audience))
        response = request(uri, Net::HTTP::Get.new(uri, "Authorization" => "Bearer #{request_token}"))
        raise Error.new("GitHub Actions refused the identity token request with #{response.code}.", status: response.code.to_i) unless response.is_a?(Net::HTTPSuccess)

        value = parse(response.body)["value"]
        raise Error.new("GitHub Actions returned no identity token.", status: response.code.to_i) unless value.is_a?(String)

        value
      end

      # Reads the identity token of the service account the workload runs as from the Google Cloud
      # metadata server, on Cloud Run, Cloud Functions, Compute Engine, or GKE with Workload Identity.
      def self.google_cloud_identity_token(audience: DEFAULT_AUDIENCE)
        uri = URI("#{GOOGLE_METADATA_IDENTITY_URL}?#{URI.encode_www_form(audience: audience)}")
        response = request(uri, Net::HTTP::Get.new(uri, "Metadata-Flavor" => "Google"))
        raise Error.new("The Google Cloud metadata server refused the identity token request with #{response.code}.", status: response.code.to_i) unless response.is_a?(Net::HTTPSuccess)

        response.body.to_s.strip
      end

      def self.request(uri, http_request)
        Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https", open_timeout: HTTP_TIMEOUT_SECONDS, read_timeout: HTTP_TIMEOUT_SECONDS) do |http|
          http.request(http_request)
        end
      end
      private_class_method :request

      def self.parse(body)
        parsed = JSON.parse(body.to_s)
        parsed.is_a?(Hash) ? parsed : {}
      rescue JSON::ParserError
        {}
      end
      private_class_method :parse
    end
  end
end
