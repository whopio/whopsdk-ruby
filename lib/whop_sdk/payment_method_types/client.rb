# frozen_string_literal: true

module Whop_sdk
  module PaymentMethodTypes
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

      # Returns whether the account can collect in-person payments with Tap to Pay on the named platform. `status` is
      # `active` when the account can collect, and `needs_onboarding` when it is eligible but not enabled yet. It is
      # `pending` while Whop enables card payments on the account, and `unsupported` otherwise. Tap to Pay is offered in
      # different countries on each platform.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :account_id
      # @option params [Whop_sdk::PaymentMethodTypes::Types::RetrieveCardPresentOnboardingPaymentMethodTypesRequestPlatform] :platform
      #
      # @example
      #   client.payment_method_types.retrieve_card_present_onboarding(platform: "ios")
      #
      # @return [Whop_sdk::Types::CardPresentOnboarding]
      def retrieve_card_present_onboarding(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["platform"] = params[:platform] if params.key?(:platform)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "payment_method_types/card_present/onboarding",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::CardPresentOnboarding.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deprecated. Set `card_present_enabled` to `true` with `PATCH /accounts/{account_id}/preferences` instead.
      # Requests in-person payments with Tap to Pay for the account, and returns the onboarding state. Whop checks the
      # payment account that the account collects on before it records the request. When the account is eligible, the
      # request enables Tap to Pay, so the returned state moves past `needs_onboarding`. A repeated request returns the
      # current state. Requires the `payout:account:update` scope, because the request changes how the account takes
      # money. A retry with the same `Idempotency-Key` returns the first response, including a refusal. After you fix
      # the cause of a refusal, send the request again with a new key.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::PaymentMethodTypes::Types::RequestCardPresentOnboardingPaymentMethodTypesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.payment_method_types.request_card_present_onboarding(platform: "ios")
      #
      # @return [Whop_sdk::Types::CardPresentOnboarding]
      def request_card_present_onboarding(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "payment_method_types/card_present/onboarding",
          body: Whop_sdk::PaymentMethodTypes::Types::RequestCardPresentOnboardingPaymentMethodTypesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::CardPresentOnboarding.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Creates the short-lived credentials a device needs to collect in-person payments for the account. The
      # credentials let a device collect payments for the account, so the caller must hold `payment:charge` on it.
      # Create a new session for each reader connection.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::PaymentMethodTypes::Types::CreateCardPresentSessionPaymentMethodTypesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.payment_method_types.create_card_present_session(
      #     account_id: "biz_xxxxxxxxxxxxxx",
      #     platform: "ios"
      #   )
      #
      # @return [Whop_sdk::PaymentMethodTypes::Types::CreateCardPresentSessionPaymentMethodTypesResponse]
      def create_card_present_session(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "payment_method_types/card_present/session",
          body: Whop_sdk::PaymentMethodTypes::Types::CreateCardPresentSessionPaymentMethodTypesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::PaymentMethodTypes::Types::CreateCardPresentSessionPaymentMethodTypesResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
