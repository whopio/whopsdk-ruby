# frozen_string_literal: true

require_relative "../../test_helper"
require "minitest/mock"
require "webmock"

WebMock::AssertionFailure.error_class = Minitest::Assertion

module WhopSDK
  module Helpers
    class TestOidc < Minitest::Test
      include WebMock::API

      ROLE_ID = "aurl_xxxxxxxxxxxxx"
      EXCHANGE_URL = "https://api.whop.com/api/v1/access_tokens/exchange"

      NO_MATCH = { error: { type: "bad_request", message: "No trust linked to this role accepts this token.", code: "oidc_exchange_no_match" } }.freeze

      def setup
        WebMock.enable!
        @now = 1_000.0
      end

      def teardown
        WebMock.reset!
        WebMock.disable!
        ENV.delete("ACTIONS_ID_TOKEN_REQUEST_URL")
        ENV.delete("ACTIONS_ID_TOKEN_REQUEST_TOKEN")
      end

      def test_exchanges_the_identity_token_for_an_access_token_assuming_the_role
        stub = stub_request(:post, EXCHANGE_URL)
               .with(
                 headers: { "Content-Type" => "application/json" },
                 body: {
                   grant_type: "urn:ietf:params:oauth:grant-type:token-exchange",
                   subject_token_type: "urn:ietf:params:oauth:token-type:id_token",
                   subject_token: "id-token",
                   role_id: ROLE_ID
                 }.to_json
               )
               .to_return(status: 200, body: { access_token: "whop-token-1", expires_in: 3600 }.to_json)

        assert_equal "whop-token-1", Oidc.access_token(role_id: ROLE_ID, identity_token: "id-token")
        assert_requested stub
      end

      def test_calls_an_identity_token_source_and_passes_an_expiry
        expires_at = Time.utc(2026, 10, 23, 14, 0, 0)
        stub = stub_request(:post, "https://sandbox-api.whop.com/api/v1/access_tokens/exchange")
               .with(body: hash_including("subject_token" => "fresh-id-token", "expires_at" => "2026-10-23T14:00:00Z"))
               .to_return(status: 200, body: { access_token: "whop-token-1", expires_in: 7200 }.to_json)

        token = Oidc.access_token(
          role_id: ROLE_ID,
          identity_token: -> { "fresh-id-token" },
          base_url: "https://sandbox-api.whop.com/api/v1/",
          expires_at: expires_at
        )

        assert_equal "whop-token-1", token
        assert_requested stub
      end

      def test_sends_the_expiry_in_utc_without_changing_the_callers_time
        local = Time.new(2026, 10, 23, 9, 0, 0, "-05:00")
        frozen_local = local.dup.freeze
        stub = stub_request(:post, EXCHANGE_URL)
               .with(body: hash_including("expires_at" => "2026-10-23T14:00:00Z"))
               .to_return(status: 200, body: { access_token: "whop-token-1", expires_in: 7200 }.to_json)

        Oidc.access_token(role_id: ROLE_ID, identity_token: "id-token", expires_at: local)
        Oidc.access_token(role_id: ROLE_ID, identity_token: "id-token", expires_at: frozen_local)

        assert_equal(-18_000, local.utc_offset)
        assert_requested stub, times: 2
      end

      def test_surfaces_the_api_error_and_code
        stub_request(:post, EXCHANGE_URL).to_return(
          status: 400,
          body: { error: { type: "bad_request", message: "No trust linked to this role accepts this token.", code: "oidc_exchange_no_match" } }.to_json
        )

        error = assert_raises(Oidc::Error) { Oidc.access_token(role_id: ROLE_ID, identity_token: "id-token") }

        assert_equal "No trust linked to this role accepts this token.", error.message
        assert_equal 400, error.status
        assert_equal "oidc_exchange_no_match", error.code
      end

      def test_requires_a_role
        assert_raises(Oidc::Error) { Oidc.access_token(role_id: "", identity_token: "id-token") }
      end

      def test_access_token_is_deprecated
        stub_exchange(granted("whop-token-1"))

        _out, warning = capture_io do
          Warning[:deprecated] = true
          Oidc.access_token(role_id: ROLE_ID, identity_token: "id-token")
        ensure
          Warning[:deprecated] = false
        end

        assert_match(/test_oidc\.rb:\d+: warning: WhopSDK::Helpers::Oidc\.access_token is deprecated/, warning)
      end

      def test_clients_exchange_at_their_own_environment_and_share_the_token_of_one
        sandbox = stub_exchange(granted("sandbox-token"), at: "https://sandbox-api.whop.com/api/v1")
        proxy = stub_exchange(granted("proxy-token"), at: "https://proxy.example.com/api/v1")
        provider = token_provider

        tokens = [
          sent_token(token: provider, environment: Whop_sdk::Environment::SANDBOX),
          sent_token(token: provider, environment: Whop_sdk::Environment::SANDBOX),
          sent_token(token: provider, environment: Whop_sdk::Environment::SANDBOX, base_url: "https://proxy.example.com/api/v1/")
        ]

        assert_equal ["Bearer sandbox-token", "Bearer sandbox-token", "Bearer proxy-token"], tokens
        assert_requested sandbox, times: 1
        assert_requested proxy, times: 1
      end

      def test_a_client_with_a_plain_token_sends_it
        assert_equal "Bearer api-key", sent_token(token: "api-key")
      end

      def test_renews_in_the_background_with_a_fresh_identity_token_while_requests_keep_the_current_one
        identity_tokens = %w[id-token-1 id-token-2]
        hold = Queue.new
        exchange = stub_exchange(granted("whop-token-1"), granted("whop-token-2"))
        provider = token_provider(-> { identity_tokens.shift.tap { |token| hold.pop if token == "id-token-2" } })

        at(0) { assert_equal "whop-token-1", access_token(provider) }
        at(3600 - 601) { assert_equal "whop-token-1", access_token(provider) }

        assert_requested exchange, times: 1
        at(3600 - 119) do
          assert_equal %w[whop-token-1 whop-token-1], Array.new(2) { access_token(provider) }
          hold << :go
          settle(provider)

          assert_equal "whop-token-2", access_token(provider)
        end

        assert_requested :post, EXCHANGE_URL, times: 1, body: hash_including("subject_token" => "id-token-2")
      end

      def test_concurrent_requests_with_no_token_share_one_exchange_and_its_error
        exchange = stub_exchange(refused)
        hold = Queue.new
        provider = token_provider(-> { hold.pop })

        callers = Array.new(5) { Thread.new { assert_raises(Oidc::Error) { access_token(provider) } } }
        Thread.pass until callers.all?(&:stop?)
        hold << "id-token"

        assert_equal 1, callers.map { |caller| caller.value.retry_at }.uniq.size
        assert_requested exchange, times: 1
      end

      def test_raises_a_failed_exchange_again_until_its_retry_time_then_exchanges
        exchange = stub_exchange(refused, refused(headers: { "Retry-After" => "7" }), granted("whop-token-1"))
        provider = token_provider

        error = at(0) { assert_raises(Oidc::Error) { access_token(provider) } }

        assert_equal [NO_MATCH.dig(:error, :message), 400, "oidc_exchange_no_match"], [error.message, error.status, error.code]
        assert_in_delta 2, error.retry_at - Time.now, 0.3
        at(1.7) { assert_equal error.retry_at, assert_raises(Oidc::Error) { access_token(provider) }.retry_at }

        assert_requested exchange, times: 1
        at(2.3) { assert_in_delta 7, assert_raises(Oidc::Error) { access_token(provider) }.retry_at - Time.now, 0.3 }
        at(10) { assert_equal "whop-token-1", access_token(provider) }

        assert_requested exchange, times: 3
      end

      def test_waits_as_long_as_the_api_asks_up_to_a_minute
        {
          { "Retry-After" => "3600" } => 60,
          { "Retry-After" => (Time.now + 20).httpdate } => 20,
          { "RateLimit-Reset" => (Time.now.to_i + 30).to_s } => 30
        }.each do |headers, seconds|
          stub_exchange(refused(headers: headers))

          assert_in_delta seconds, retry_in(token_provider), 1.1
        end
      end

      def test_doubles_the_backoff_with_each_failure_in_a_row_and_starts_over_after_a_success
        stub_exchange(refused, refused, refused, granted("whop-token-1"), refused)
        provider = token_provider

        { 0 => 2, 10 => 4, 20 => 8 }.each { |now, seconds| at(now) { assert_in_delta seconds, retry_in(provider), seconds * 0.11 } }

        at(30) { assert_equal "whop-token-1", access_token(provider) }
        at(3630) { assert_in_delta 2, retry_in(provider), 0.22 }
      end

      def test_renews_a_short_lived_token_no_earlier_than_halfway_through_its_life
        exchange = stub_exchange({ status: 200, body: { access_token: "whop-token-1", expires_in: 100 }.to_json })
        provider = token_provider

        [0, 49].each { |seconds| at(seconds) { access_token(provider) && settle(provider) } }

        assert_requested exchange, times: 1
        at(51) { access_token(provider) && settle(provider) }

        assert_requested exchange, times: 2
      end

      def test_an_identity_token_source_that_cannot_load_is_a_failed_exchange
        asked = 0
        provider = token_provider(-> { (asked += 1) && require("no_such_identity_gem") })

        errors = Array.new(2) { assert_raises(Oidc::Error) { access_token(provider) } }

        assert_equal 1, asked
        assert(errors.all? { |error| error.retry_at && error.cause.is_a?(LoadError) })
      end

      def test_a_failed_renewal_keeps_the_current_token_until_thirty_seconds_before_it_expires
        stub_exchange(granted("whop-token-1"), refused)
        provider = token_provider

        [0, 3600 - 60, 3600 - 31].each do |seconds|
          at(seconds) { assert_equal "whop-token-1", access_token(provider) }
          settle(provider)
        end

        at(3600 - 30) { assert_raises(Oidc::Error) { access_token(provider) } }
      end

      def test_requests_exchange_again_when_the_renewal_the_process_was_frozen_in_failed
        assert_equal %w[whop-token-3 whop-token-3], requests_during_a_renewal_that_takes(3 * 3600, refused)
        assert_requested :post, EXCHANGE_URL, times: 3
      end

      def test_requests_exchange_again_when_the_renewal_the_process_was_frozen_in_returned_a_token_that_has_expired
        assert_equal %w[whop-token-3 whop-token-3], requests_during_a_renewal_that_takes(3 * 3600, granted("whop-token-2"))
        assert_requested :post, EXCHANGE_URL, times: 3
      end

      def test_a_renewal_that_fails_as_the_token_stops_being_usable_raises_its_error
        assert_equal ["oidc_exchange_no_match"] * 2, requests_during_a_renewal_that_takes(2, refused)
        assert_requested :post, EXCHANGE_URL, times: 2
      end

      def test_a_hung_identity_token_source_fails_the_renewal_at_its_deadline
        provider = token_provider(-> { sleep })
        timeout = Timeout.method(:timeout)
        sooner = ->(seconds, *error, &work) { timeout.call(seconds / 600.0, *error, &work) }

        error = Timeout.stub(:timeout, sooner) { assert_raises(Oidc::Error) { access_token(provider) } }

        assert_equal "The token renewal timed out after 30 seconds.", error.message
        assert_instance_of Timeout::Error, error.cause
      end

      def test_a_process_forked_during_a_renewal_starts_its_own
        stub_exchange(granted("whop-token-1"))
        parent = Process.pid
        provider = token_provider(-> { Process.pid == parent ? sleep : "id-token" })
        waiting = Thread.new { access_token(provider) }
        Thread.pass until waiting.stop?

        child = fork { exit!(access_token(provider) == "whop-token-1" ? 0 : 1) }
        _pid, status = Process.wait2(child)

        assert_predicate status, :success?
      ensure
        waiting&.kill
      end

      def test_requires_a_role_and_an_identity_token_it_can_ask_for_again
        assert_raises(Oidc::Error) { Oidc.token_provider(role_id: "", identity_token: -> { "id-token" }) }
        assert_raises(Oidc::Error) { Oidc.token_provider(role_id: ROLE_ID, identity_token: "id-token") }
      end

      def test_github_actions_identity_token_requests_the_whop_audience
        ENV["ACTIONS_ID_TOKEN_REQUEST_URL"] = "https://pipelines.actions.githubusercontent.com/abc/idtoken?api-version=2.0"
        ENV["ACTIONS_ID_TOKEN_REQUEST_TOKEN"] = "request-token"
        stub = stub_request(:get, "https://pipelines.actions.githubusercontent.com/abc/idtoken")
               .with(query: { "api-version" => "2.0", "audience" => Oidc::DEFAULT_AUDIENCE }, headers: { "Authorization" => "Bearer request-token" })
               .to_return(status: 200, body: { value: "github-id-token" }.to_json)

        assert_equal "github-id-token", Oidc.github_actions_identity_token
        assert_requested stub
      end

      def test_github_actions_identity_token_explains_the_missing_permission
        error = assert_raises(Oidc::Error) { Oidc.github_actions_identity_token }

        assert_match(/id-token: write/, error.message)
      end

      def test_google_cloud_identity_token_asks_the_metadata_server
        stub = stub_request(:get, Oidc::GOOGLE_METADATA_IDENTITY_URL)
               .with(query: { "audience" => "https://example.com" }, headers: { "Metadata-Flavor" => "Google" })
               .to_return(status: 200, body: "google-id-token\n")

        assert_equal "google-id-token", Oidc.google_cloud_identity_token(audience: "https://example.com")
        assert_requested stub
      end

      private

      def token_provider(identity_token = -> { "id-token" })
        Oidc.token_provider(role_id: ROLE_ID, identity_token: identity_token)
      end

      # What two requests get, a token or an error's code, that wait for a renewal sent 31 seconds before expiry.
      def requests_during_a_renewal_that_takes(seconds, ended)
        sent = Queue.new
        read = Queue.new
        renewal = ->(_request) {
          sent << true
          read.pop
          ended
        }
        stub_exchange(granted("whop-token-1"), renewal, granted("whop-token-3"))
        provider = token_provider

        at(0) { assert_equal "whop-token-1", access_token(provider) }
        at(3600 - 31) do
          assert_equal "whop-token-1", access_token(provider)
          sent.pop
        end
        at(3600 - 31 + seconds) do
          waiting = Array.new(2) { Thread.new { token_or_error_code(provider) } }
          Thread.pass until waiting.all?(&:stop?)
          read << true
          waiting.map(&:value)
        end
      end

      def token_or_error_code(provider)
        access_token(provider)
      rescue Oidc::Error => e
        e.code
      end

      def granted(token) = { status: 200, body: { access_token: token, expires_in: 3600 }.to_json }

      def refused(headers: {}) = { status: 400, headers: headers, body: NO_MATCH.to_json }

      def stub_exchange(*responses, at: "https://api.whop.com/api/v1")
        stub_request(:post, "#{at}/access_tokens/exchange").to_return(*responses)
      end

      def retry_in(provider) = assert_raises(Oidc::Error) { access_token(provider) }.retry_at - Time.now

      def access_token(provider) = provider.for_client("https://api.whop.com/api/v1").access_token

      def at(seconds, &) = Oidc.stub(:monotonic_now, @now + seconds, &)

      def settle(provider)
        provider.for_client("https://api.whop.com/api/v1").instance_variable_get(:@renewal)&.join
      end

      def sent_token(**options)
        sent = nil
        stub_request(:get, %r{/api/v1/users/user_xxxxxxxxxxxxx}).to_return do |request|
          sent = request.headers["Authorization"]
          { status: 404, body: "{}" }
        end
        assert_raises(Whop_sdk::Errors::NotFoundError) do
          Whop_sdk::Client.new(**options, max_retries: 0).users.retrieve(id: "user_xxxxxxxxxxxxx")
        end
        sent
      end
    end
  end
end
