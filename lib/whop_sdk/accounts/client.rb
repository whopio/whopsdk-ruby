# frozen_string_literal: true

module Whop_sdk
  module Accounts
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

      # Lists accounts visible to the credential. User tokens return the user's business accounts; Account API keys
      # return the requesting account and its subaccounts.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [Integer, nil] :last
      # @option params [String, nil] :before
      # @option params [Whop_sdk::Accounts::Types::ListAccountsRequestOrder, nil] :order
      # @option params [Whop_sdk::Accounts::Types::ListAccountsRequestDirection, nil] :direction
      # @option params [Whop_sdk::Accounts::Types::ListAccountsRequestStatus, nil] :status
      # @option params [String, nil] :query
      # @option params [String, nil] :created_after
      # @option params [String, nil] :created_before
      # @option params [String, nil] :external_id
      # @option params [Integer, nil] :volume_min
      # @option params [Integer, nil] :volume_max
      # @option params [String, nil] :parent_account_id
      # @option params [String, nil] :owner_id
      #
      # @example
      #   client.accounts.list
      #
      # @return [Whop_sdk::Accounts::Types::ListAccountsResponse]
      def list(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["first"] = params[:first] if params.key?(:first)
        query_params["after"] = params[:after] if params.key?(:after)
        query_params["last"] = params[:last] if params.key?(:last)
        query_params["before"] = params[:before] if params.key?(:before)
        query_params["order"] = params[:order] if params.key?(:order)
        query_params["direction"] = params[:direction] if params.key?(:direction)
        query_params["status"] = params[:status] if params.key?(:status)
        query_params["query"] = params[:query] if params.key?(:query)
        query_params["created_after"] = params[:created_after] if params.key?(:created_after)
        query_params["created_before"] = params[:created_before] if params.key?(:created_before)
        query_params["external_id"] = params[:external_id] if params.key?(:external_id)
        query_params["volume_min"] = params[:volume_min] if params.key?(:volume_min)
        query_params["volume_max"] = params[:volume_max] if params.key?(:volume_max)
        query_params["parent_account_id"] = params[:parent_account_id] if params.key?(:parent_account_id)
        query_params["owner_id"] = params[:owner_id] if params.key?(:owner_id)

        Whop_sdk::Internal::CursorItemIterator.new(
          cursor_field: :end_cursor,
          item_field: :data,
          initial_cursor: query_params["after"]
        ) do |next_cursor|
          query_params["after"] = next_cursor
          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "GET",
            path: "accounts",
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
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::Accounts::Types::ListAccountsResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Creates an account. User tokens create business accounts. Account API keys create subaccounts. Tax fields
      # (`tax_remitted_by`, `tax_type`, `product_tax_code_id`, `business_address`, `tax_identifiers`) are configured
      # with Update Account, not at creation. Partner codes for subaccounts are not available to all accounts yet.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Accounts::Types::CreateAccountsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.accounts.create
      #
      # @return [Whop_sdk::Types::Account]
      def create(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "accounts",
          body: Whop_sdk::Accounts::Types::CreateAccountsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Account.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieves the account associated with the current Account API key.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Boolean, nil] :include_trading
      #
      # @example
      #   client.accounts.me
      #
      # @return [Whop_sdk::Types::Account]
      def me(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["include_trading"] = params[:include_trading] if params.key?(:include_trading)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "accounts/me",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Account.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Finds accounts by name among the accounts the credential can list. Support searches cover every account and
      # return only the 50 best matches.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [Integer, nil] :last
      # @option params [String, nil] :before
      # @option params [String] :query
      # @option params [Whop_sdk::Accounts::Types::SearchAccountsRequestOrder, nil] :order
      # @option params [Whop_sdk::Accounts::Types::SearchAccountsRequestDirection, nil] :direction
      #
      # @example
      #   client.accounts.search(query: "query")
      #
      # @return [Whop_sdk::Accounts::Types::SearchAccountsResponse]
      def search(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["first"] = params[:first] if params.key?(:first)
        query_params["after"] = params[:after] if params.key?(:after)
        query_params["last"] = params[:last] if params.key?(:last)
        query_params["before"] = params[:before] if params.key?(:before)
        query_params["query"] = params[:query] if params.key?(:query)
        query_params["order"] = params[:order] if params.key?(:order)
        query_params["direction"] = params[:direction] if params.key?(:direction)

        Whop_sdk::Internal::CursorItemIterator.new(
          cursor_field: :end_cursor,
          item_field: :data,
          initial_cursor: query_params["after"]
        ) do |next_cursor|
          query_params["after"] = next_cursor
          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "GET",
            path: "accounts/search",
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
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::Accounts::Types::SearchAccountsResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Retrieves an account visible to the credential by ID or public route, including its crypto wallet.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [Boolean, nil] :include_trading
      #
      # @example
      #   client.accounts.retrieve(id: "id")
      #
      # @return [Whop_sdk::Types::Account]
      def retrieve(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["include_trading"] = params[:include_trading] if params.key?(:include_trading)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "accounts/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Account.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a subaccount directly owned by the authenticated platform account. The account must have no settled,
      # pending, or reserved balance in any currency and no active, trialing, or past-due memberships. Memberships with
      # payments paused and no resume date do not block deletion, unless Whop has disabled payments for the account. The
      # account stops resolving immediately, and its products, plans, and team access are removed in the background.
      # Payment history is retained. Deletion cannot be undone through the API. This cannot delete the platform account
      # itself or an account owned by another platform.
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
      #   client.accounts.delete(id: "id")
      #
      # @return [Whop_sdk::Accounts::Types::DeleteAccountsResponse]
      def delete(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "DELETE",
          path: "accounts/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Accounts::Types::DeleteAccountsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Updates an account. User tokens can update business accounts; Account API keys can update subaccounts.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Accounts::Types::UpdateAccountsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.accounts.update(id: "id")
      #
      # @return [Whop_sdk::Types::Account]
      def update(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Accounts::Types::UpdateAccountsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "PATCH",
          path: "accounts/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Account.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Starts an LLC or C-Corp formation for a business account. The application is validated and the response returns
      # a hosted checkout URL; once paid, the filing is submitted. Track progress through the account's
      # [`company_formation`](/api-reference/accounts/retrieve-account) field on Retrieve Account.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Accounts::Types::FormCompanyAccountsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.accounts.form_company(
      #     id: "id",
      #     business_address: {
      #       city: "Austin",
      #       country: "US",
      #       line1: "4180 Burnet Rd",
      #       line2: "Suite 2",
      #       postal_code: "78756",
      #       state: "TX"
      #     },
      #     business_name: "Shine Time Auto Detailing",
      #     business_phone: "+15125550142",
      #     business_website: "https://shinetime.example",
      #     entity_suffix: "LLC",
      #     entity_type: "llc",
      #     expedite_ein: true,
      #     formation_state: "WY",
      #     founders: [{
      #       address: {
      #         city: "Austin",
      #         country: "US",
      #         line1: "907 Ridgemont Dr",
      #         line2: "Apt 4",
      #         postal_code: "78704",
      #         state: "TX"
      #       },
      #       date_of_birth: "1988-03-14",
      #       email: "marcus@shinetime.example",
      #       first_name: "Marcus",
      #       is_primary: true,
      #       last_name: "Webb",
      #       ownership_percentage: 100,
      #       phone: "+15125550142",
      #       roles: ["president"],
      #       ssn: "123-45-6789"
      #     }],
      #     share_structure: {
      #       number_of_shares: 123,
      #       value: 123
      #     },
      #     use_registered_agent: true
      #   )
      #
      # @return [Whop_sdk::Accounts::Types::FormCompanyAccountsResponse]
      def form_company(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Accounts::Types::FormCompanyAccountsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "accounts/#{URI.encode_uri_component(params[:id].to_s)}/form_company",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Accounts::Types::FormCompanyAccountsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Queues one background retry of the account's failed ads payments across its campaigns, using the account's
      # configured ads payment methods. A queued response does not mean payment succeeded; read each campaign's
      # `delivery_status` and `issues` for the outcome. Successful settlement clears the payment block without changing
      # a configured `active` or `paused` status; a legacy `payment_failed` status becomes `paused`. Returns an error
      # when the account has no failed ads payments, or while a previous retry for the account is queued or running.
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
      #   client.accounts.retry_ads_payment(id: "id")
      #
      # @return [Whop_sdk::Accounts::Types::RetryAdsPaymentAccountsResponse]
      def retry_ads_payment(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "accounts/#{URI.encode_uri_component(params[:id].to_s)}/retry_ads_payment",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Accounts::Types::RetryAdsPaymentAccountsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Suspends a subaccount directly owned by the authenticated platform account. This cannot suspend the platform
      # account itself or an account owned by another platform.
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
      #   client.accounts.suspend(id: "id")
      #
      # @return [Whop_sdk::Types::Account]
      def suspend(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "accounts/#{URI.encode_uri_component(params[:id].to_s)}/suspend",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Account.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Transfers ownership of the account to another user, identified by user ID or email address. If the recipient
      # already holds the owner role, ownership moves immediately; otherwise they get an invite and ownership moves when
      # they accept. The Whop CLI and MCP can hand off a business their user owns as a partner (`as_partner: true`) with
      # the `partner:handoff` scope; other OAuth apps cannot transfer ownership.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Accounts::Types::TransferOwnershipAccountsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.accounts.transfer_ownership(
      #     id: "id",
      #     identifier: "marcus@shinetime.example"
      #   )
      #
      # @return [Whop_sdk::Accounts::Types::TransferOwnershipAccountsResponse]
      def transfer_ownership(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Accounts::Types::TransferOwnershipAccountsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "accounts/#{URI.encode_uri_component(params[:id].to_s)}/transfer_ownership",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Accounts::Types::TransferOwnershipAccountsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # @return [Whop_sdk::AffiliateProgram::Client]
      def affiliate_program
        @affiliate_program ||= Whop_sdk::Accounts::AffiliateProgram::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Whop_sdk::CustomerTracking::Client]
      def customer_tracking
        @customer_tracking ||= Whop_sdk::Accounts::CustomerTracking::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Whop_sdk::Fees::Client]
      def fees
        @fees ||= Whop_sdk::Accounts::Fees::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Whop_sdk::FinancingProviders::Client]
      def financing_providers
        @financing_providers ||= Whop_sdk::Accounts::FinancingProviders::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Whop_sdk::Preferences::Client]
      def preferences
        @preferences ||= Whop_sdk::Accounts::Preferences::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Whop_sdk::Reserves::Client]
      def reserves
        @reserves ||= Whop_sdk::Accounts::Reserves::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end
    end
  end
end
