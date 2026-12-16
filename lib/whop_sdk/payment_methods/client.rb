# frozen_string_literal: true

module Whop_sdk
  module PaymentMethods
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

      # Lists saved payment methods, newest first. Pass `member_id` for a member's wallet, or `account_id` for the
      # account's own wallet. Pass neither to list your own saved payment methods.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :member_id
      # @option params [String, nil] :account_id
      # @option params [String, nil] :created_before
      # @option params [String, nil] :created_after
      # @option params [Whop_sdk::PaymentMethods::Types::ListPaymentMethodsRequestFutureUsage, nil] :future_usage
      # @option params [Whop_sdk::Types::PaymentMethodTypes, nil] :payment_method_types
      # @option params [Whop_sdk::Types::CardBrands, nil] :card_brands
      # @option params [Whop_sdk::Types::CardFundingTypes, nil] :card_funding_types
      # @option params [Boolean, nil] :has_payer_document
      # @option params [Whop_sdk::PaymentMethods::Types::ListPaymentMethodsRequestBillingAddressLevel, nil] :billing_address_level
      # @option params [Boolean, nil] :expired
      # @option params [Boolean, nil] :broken
      # @option params [Whop_sdk::PaymentMethods::Types::ListPaymentMethodsRequestOrder, nil] :order
      # @option params [Whop_sdk::PaymentMethods::Types::ListPaymentMethodsRequestDirection, nil] :direction
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [Integer, nil] :last
      # @option params [String, nil] :before
      #
      # @example
      #   client.payment_methods.list
      #
      # @return [Whop_sdk::PaymentMethods::Types::ListPaymentMethodsResponse]
      def list(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["member_id"] = params[:member_id] if params.key?(:member_id)
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["created_before"] = params[:created_before] if params.key?(:created_before)
        query_params["created_after"] = params[:created_after] if params.key?(:created_after)
        query_params["future_usage"] = params[:future_usage] if params.key?(:future_usage)
        query_params["payment_method_types"] = params[:payment_method_types] if params.key?(:payment_method_types)
        query_params["card_brands"] = params[:card_brands] if params.key?(:card_brands)
        query_params["card_funding_types"] = params[:card_funding_types] if params.key?(:card_funding_types)
        query_params["has_payer_document"] = params[:has_payer_document] if params.key?(:has_payer_document)
        query_params["billing_address_level"] = params[:billing_address_level] if params.key?(:billing_address_level)
        query_params["expired"] = params[:expired] if params.key?(:expired)
        query_params["broken"] = params[:broken] if params.key?(:broken)
        query_params["order"] = params[:order] if params.key?(:order)
        query_params["direction"] = params[:direction] if params.key?(:direction)
        query_params["first"] = params[:first] if params.key?(:first)
        query_params["after"] = params[:after] if params.key?(:after)
        query_params["last"] = params[:last] if params.key?(:last)
        query_params["before"] = params[:before] if params.key?(:before)

        Whop_sdk::Internal::CursorItemIterator.new(
          cursor_field: :end_cursor,
          item_field: :data,
          initial_cursor: query_params["after"]
        ) do |next_cursor|
          query_params["after"] = next_cursor
          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "GET",
            path: "payment_methods",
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
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::PaymentMethods::Types::ListPaymentMethodsResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Retrieves a saved payment method. Pass `member_id` or `account_id` to look in that wallet. Pass neither to look
      # in your own saved payment methods.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String, nil] :member_id
      # @option params [String, nil] :account_id
      #
      # @example
      #   client.payment_methods.retrieve(id: "id")
      #
      # @return [Whop_sdk::Types::PaymentMethod]
      def retrieve(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["member_id"] = params[:member_id] if params.key?(:member_id)
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "payment_methods/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::PaymentMethod.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a saved payment method. Pass `member_id` to remove it from that member's wallet. Pass nothing to delete
      # one of your own. A payment method on an active subscription cannot be deleted.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String, nil] :member_id
      #
      # @example
      #   client.payment_methods.delete_payment_method(id: "id")
      #
      # @return [Whop_sdk::PaymentMethods::Types::DeletePaymentMethodResponse]
      def delete_payment_method(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["member_id"] = params[:member_id] if params.key?(:member_id)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "DELETE",
          path: "payment_methods/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::PaymentMethods::Types::DeletePaymentMethodResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
