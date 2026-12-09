# frozen_string_literal: true

module Whop_sdk
  module Domains
    class Client
      # @param client [Whop_sdk::Internal::Http::RawClient]
      # @param base_url [String, nil]
      # @param environment [Hash[Symbol, String], nil]
      #
      # @return [void]
      def initialize(client:, base_url: nil, environment: nil)
        @client = client
        @base_url = base_url
        @environment = environment
      end

      # Lists your domains. Filter by account, app, status, hostname, or the state of a capability.
      #
      # Pass `search` to find domains to buy instead: the exact domain first, even when taken, then your name on popular
      # extensions, then suggestions. Pass `tlds` to check only the extensions you choose. Results aren't reserved.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :account_id
      # @option params [String, nil] :app_id
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestStatus, nil] :status
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestOrder, nil] :order
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestDirection, nil] :direction
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [Integer, nil] :last
      # @option params [String, nil] :before
      # @option params [String, nil] :search
      # @option params [String, nil] :tlds
      # @option params [String, nil] :domain
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestVerification, nil] :verification
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestRegistration, nil] :registration
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestPlatform, nil] :platform
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestSubdomain, nil] :subdomain
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestWebsite, nil] :website
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestApplePay, nil] :apple_pay
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestPixel, nil] :pixel
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestEmail, nil] :email
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestTransfer, nil] :transfer
      # @option params [Whop_sdk::Domains::Types::ListDomainsRequestAuditType, nil] :audit_type
      #
      # @example
      #   client.domains.list(tlds: ["com"])
      #
      # @return [Whop_sdk::Domains::Types::ListDomainsResponse]
      def list(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["app_id"] = params[:app_id] if params.key?(:app_id)
        query_params["status"] = params[:status] if params.key?(:status)
        query_params["order"] = params[:order] if params.key?(:order)
        query_params["direction"] = params[:direction] if params.key?(:direction)
        query_params["first"] = params[:first] if params.key?(:first)
        query_params["after"] = params[:after] if params.key?(:after)
        query_params["last"] = params[:last] if params.key?(:last)
        query_params["before"] = params[:before] if params.key?(:before)
        query_params["search"] = params[:search] if params.key?(:search)
        query_params["tlds"] = params[:tlds] if params.key?(:tlds)
        query_params["domain"] = params[:domain] if params.key?(:domain)
        query_params["verification"] = params[:verification] if params.key?(:verification)
        query_params["registration"] = params[:registration] if params.key?(:registration)
        query_params["platform"] = params[:platform] if params.key?(:platform)
        query_params["subdomain"] = params[:subdomain] if params.key?(:subdomain)
        query_params["website"] = params[:website] if params.key?(:website)
        query_params["apple_pay"] = params[:apple_pay] if params.key?(:apple_pay)
        query_params["pixel"] = params[:pixel] if params.key?(:pixel)
        query_params["email"] = params[:email] if params.key?(:email)
        query_params["transfer"] = params[:transfer] if params.key?(:transfer)
        query_params["audit_type"] = params[:audit_type] if params.key?(:audit_type)

        Whop_sdk::Internal::CursorItemIterator.new(
          cursor_field: :end_cursor,
          item_field: :data,
          initial_cursor: query_params["after"]
        ) do |next_cursor|
          query_params["after"] = next_cursor
          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "GET",
            path: "domains",
            query: query_params,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Whop_sdk::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::Domains::Types::ListDomainsResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Adds a domain to your account with the capabilities you want.
      #
      # Pass `registration` to buy the domain through Whop; it's the default when you pass no capability. Pay its
      # `amount_due` at `purchase_url`, or pass `registration.payment_method_id` to charge a saved card. Whop then
      # registers it, runs its DNS, and renews it every year while `auto_renew` is on.
      #
      # Pass `registration.auth_code` to transfer in a domain you own at another registrar. The transfer starts once its
      # `amount_due` is paid, or at once when `amount_due` is `null`. While `registration.phase` is `transferring`, its
      # `issues` say what the transfer needs from you.
      #
      # Pass `verification` to connect a domain you registered elsewhere: its `issues` list the TXT and routing records
      # to publish. A subdomain of a domain this account bought through Whop takes `subdomain` by default, and Whop
      # publishes its DNS records itself. Pass `website` with an `app_id` to serve that app on the domain.
      #
      # To change a domain you already have, update it instead. Adding a domain this account deleted revives it under
      # its original ID.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Domains::Types::CreateDomainsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.domains.create(domain: "www.bought.com")
      #
      # @return [Whop_sdk::Types::Domain]
      def create(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "domains",
          body: Whop_sdk::Domains::Types::CreateDomainsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Domain.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieves a domain by ID or hostname. Both return the same domain, shown as fully as you can see it: everything
      # for your own accounts, and only who has it and what it serves for anyone else.
      #
      # A hostname no domain on Whop has comes back with its `availability` instead.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.domains.retrieve(id: "id")
      #
      # @return [Whop_sdk::Types::Domain]
      def retrieve(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "domains/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Domain.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Removes the domain from your account and releases its capabilities in the background. Deleting an unpaid
      # purchase cancels it, and deleting a transfer cancels it and refunds it while the current registrar can still
      # stop it. A registered domain can't be deleted; turn off `auto_renew` and it's released after it expires. Adding
      # the domain to this account again revives it under the same ID.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.domains.delete(id: "id")
      #
      # @return [Whop_sdk::Types::Domain]
      def delete(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "DELETE",
          path: "domains/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Domain.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes a domain's capabilities or metadata. Pass a capability to add it or change its settings, or `null` to
      # release it; capabilities you leave out don't change. Passing a capability that needs action again retries it.
      # Releasing every capability keeps the domain, `idle`; delete it to remove it.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Domains::Types::UpdateDomainsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.domains.update(id: "id")
      #
      # @return [Whop_sdk::Types::Domain]
      def update(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Domains::Types::UpdateDomainsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "PATCH",
          path: "domains/#{URI.encode_uri_component(params[:id].to_s)}",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Domain.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Checks the domain's DNS, payment, and provider state again now instead of at its next scheduled check. With
      # `pixel_audit`, it also starts a new audit of the site's pixel. Returns the domain as saved. Retrieve it again to
      # see the result.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Domains::Types::CheckDomainsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.domains.check(id: "id")
      #
      # @return [Whop_sdk::Types::Domain]
      def check(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Domains::Types::CheckDomainsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "domains/#{URI.encode_uri_component(params[:id].to_s)}/check",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Domain.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
