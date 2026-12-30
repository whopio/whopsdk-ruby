# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Preferences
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

        # Retrieves the account's preferences: a singleton settings document keyed by preference name.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :account_id
        #
        # @example
        #   client.accounts.preferences.retrieve(account_id: "account_id")
        #
        # @return [Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponse]
        def retrieve(request_options: {}, **params)
          params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "GET",
            path: "accounts/#{URI.encode_uri_component(params[:account_id].to_s)}/preferences",
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Whop_sdk::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponse.load(response.body))
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # Updates the account's preferences. Keys left out keep their current values. In `affiliate_program` and
        # `ads_triple_whale_integration`, only the fields you send change. `customer_tracking`, `card_surcharge`,
        # `ads_payment_methods` and `handwritten_cards_payment_method` replace their stored value as a whole.
        #
        # The required scope depends on which preferences you update.
        #
        # - `ad_campaign:create`: `ads_payment_methods`, `ads_reporting_currency`, `ads_scheduling_timezone`,
        # `ads_triple_whale_integration`, `ads_certifications`.
        # - `payout:account:update`: `cards_auto_top_up`, `cards_notifications`, `card_application_image`,
        # `covers_subaccount_negative_balances`, `merchant_of_record`, `card_present_enabled`.
        # - `payment:manage`: `off_session_payment_rules`, `handwritten_cards_payment_method`.
        # - `payment:dispute`: `dispute_fighter_enabled`, `dispute_insurance`,
        # `dispute_alert_auto_refund_threshold_usd`.
        # - `company:update`: `economic_intelligence_duration_key`, `economic_intelligence_auto_renew`,
        # `review_request_emails`, `cancellation_emails`, `renewal_reminder_emails`, `failed_payment_emails`,
        # `invoice_reminder_emails`, `subaccount_notifications`, `subaccount_team_view_only`, `card_surcharge`,
        # `apple_iap_fee_payer`.
        # - `company:manage_checkout`: `feedback_options`, `allow_disabled_card_brands_on_rebills`, `customer_tracking`,
        # `pos_receipt`.
        # - `affiliate:update`: `affiliate_program`.
        #
        # To update keys under more than one scope, the API key needs all of those scopes.
        #
        # @param request_options [Hash]
        # @param params [Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :account_id
        #
        # @example
        #   client.accounts.preferences.update(account_id: "account_id")
        #
        # @return [Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesResponse]
        def update(request_options: {}, **params)
          params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
          request_data = Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequest.new(params).to_h
          non_body_param_names = %w[account_id]
          body = request_data.except(*non_body_param_names)

          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "PATCH",
            path: "accounts/#{URI.encode_uri_component(params[:account_id].to_s)}/preferences",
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
            (response.body.to_s.empty? ? nil : Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesResponse.load(response.body))
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end
    end
  end
end
