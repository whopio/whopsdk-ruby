# frozen_string_literal: true

module Whop_sdk
  module Payments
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

      # Lists payments, newest first. By default, returns sales for the accounts your credential can read: an account
      # credential's own account, or every account a user can read payments for. Set `mode` to `user_sales` to list the
      # sales the signed-in user received personally, outside any account. With a user credential, set `user_id` to `me`
      # to list the user's own payments, including their purchases from any account; a purchase leaves out the account's
      # side of the payment, such as `amount_after_fees`, `metadata` and the risk fields.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Whop_sdk::Payments::Types::ListPaymentsRequestMode, nil] :mode
      # @option params [String, nil] :account_id
      # @option params [Whop_sdk::Payments::Types::ListPaymentsRequestStatus, nil] :status
      # @option params [Whop_sdk::Payments::Types::ListPaymentsRequestTrackingStatus, nil] :tracking_status
      # @option params [Whop_sdk::Payments::Types::ListPaymentsRequestBillingReason, nil] :billing_reason
      # @option params [String, nil] :currency
      # @option params [String, nil] :user_id
      # @option params [String, nil] :query
      # @option params [Boolean, nil] :include_subaccounts
      # @option params [String, nil] :member_id
      # @option params [String, nil] :membership_id
      # @option params [String, nil] :product_id
      # @option params [String, nil] :variant_id
      # @option params [String, nil] :created_before
      # @option params [String, nil] :created_after
      # @option params [Whop_sdk::Payments::Types::ListPaymentsRequestStatusesItem, nil] :statuses
      # @option params [Whop_sdk::Payments::Types::ListPaymentsRequestSubstatusesItem, nil] :substatuses
      # @option params [Whop_sdk::Payments::Types::ListPaymentsRequestBillingReasonsItem, nil] :billing_reasons
      # @option params [String, nil] :currencies
      # @option params [Integer, nil] :min_amount
      # @option params [Integer, nil] :max_amount
      # @option params [String, nil] :variant_ids
      # @option params [String, nil] :product_ids
      # @option params [Whop_sdk::Payments::Types::ListPaymentsRequestPaymentMethodsItem, nil] :payment_methods
      # @option params [Whop_sdk::Payments::Types::ListPaymentsRequestTrackingStatesItem, nil] :tracking_states
      # @option params [String, nil] :refunded_after
      # @option params [String, nil] :refunded_before
      # @option params [String, nil] :dispute_alerted_after
      # @option params [String, nil] :dispute_alerted_before
      # @option params [String, nil] :dispute_created_after
      # @option params [String, nil] :dispute_created_before
      # @option params [Whop_sdk::Payments::Types::ListPaymentsRequestOrder, nil] :order
      # @option params [Whop_sdk::Payments::Types::ListPaymentsRequestDirection, nil] :direction
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [Integer, nil] :last
      # @option params [String, nil] :before
      # @option params [Boolean, nil] :include_total_count
      #
      # @example
      #   client.payments.list(
      #     currencies: ["eur"],
      #     min_amount: 995,
      #     max_amount: 995,
      #     variant_ids: ["plan_xxxxxxxxxxxxx"],
      #     product_ids: ["prod_xxxxxxxxxxxxx"]
      #   )
      #
      # @return [Whop_sdk::Payments::Types::ListPaymentsResponse]
      def list(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["mode"] = params[:mode] if params.key?(:mode)
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["status"] = params[:status] if params.key?(:status)
        query_params["tracking_status"] = params[:tracking_status] if params.key?(:tracking_status)
        query_params["billing_reason"] = params[:billing_reason] if params.key?(:billing_reason)
        query_params["currency"] = params[:currency] if params.key?(:currency)
        query_params["user_id"] = params[:user_id] if params.key?(:user_id)
        query_params["query"] = params[:query] if params.key?(:query)
        query_params["include_subaccounts"] = params[:include_subaccounts] if params.key?(:include_subaccounts)
        query_params["member_id"] = params[:member_id] if params.key?(:member_id)
        query_params["membership_id"] = params[:membership_id] if params.key?(:membership_id)
        query_params["product_id"] = params[:product_id] if params.key?(:product_id)
        query_params["variant_id"] = params[:variant_id] if params.key?(:variant_id)
        query_params["created_before"] = params[:created_before] if params.key?(:created_before)
        query_params["created_after"] = params[:created_after] if params.key?(:created_after)
        query_params["statuses"] = params[:statuses] if params.key?(:statuses)
        query_params["substatuses"] = params[:substatuses] if params.key?(:substatuses)
        query_params["billing_reasons"] = params[:billing_reasons] if params.key?(:billing_reasons)
        query_params["currencies"] = params[:currencies] if params.key?(:currencies)
        query_params["min_amount"] = params[:min_amount] if params.key?(:min_amount)
        query_params["max_amount"] = params[:max_amount] if params.key?(:max_amount)
        query_params["variant_ids"] = params[:variant_ids] if params.key?(:variant_ids)
        query_params["product_ids"] = params[:product_ids] if params.key?(:product_ids)
        query_params["payment_methods"] = params[:payment_methods] if params.key?(:payment_methods)
        query_params["tracking_states"] = params[:tracking_states] if params.key?(:tracking_states)
        query_params["refunded_after"] = params[:refunded_after] if params.key?(:refunded_after)
        query_params["refunded_before"] = params[:refunded_before] if params.key?(:refunded_before)
        query_params["dispute_alerted_after"] = params[:dispute_alerted_after] if params.key?(:dispute_alerted_after)
        query_params["dispute_alerted_before"] = params[:dispute_alerted_before] if params.key?(:dispute_alerted_before)
        query_params["dispute_created_after"] = params[:dispute_created_after] if params.key?(:dispute_created_after)
        query_params["dispute_created_before"] = params[:dispute_created_before] if params.key?(:dispute_created_before)
        query_params["order"] = params[:order] if params.key?(:order)
        query_params["direction"] = params[:direction] if params.key?(:direction)
        query_params["first"] = params[:first] if params.key?(:first)
        query_params["after"] = params[:after] if params.key?(:after)
        query_params["last"] = params[:last] if params.key?(:last)
        query_params["before"] = params[:before] if params.key?(:before)
        query_params["include_total_count"] = params[:include_total_count] if params.key?(:include_total_count)

        Whop_sdk::Internal::CursorItemIterator.new(
          cursor_field: :end_cursor,
          item_field: :data,
          initial_cursor: query_params["after"]
        ) do |next_cursor|
          query_params["after"] = next_cursor
          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "GET",
            path: "payments",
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
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::Payments::Types::ListPaymentsResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Charges a buyer for one or more variants with a payment method already on file (`member_id` and
      # `payment_method_id`), or with a `confirmation_token` for a method the buyer just supplied. Collection runs in
      # the background, so the response is the payment as created, not its outcome: poll Retrieve payment status for how
      # far it has got and what the buyer must still do.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Payments::Types::CreatePaymentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.payments.create(account_id: "biz_xxxxxxxxxxxxxx")
      #
      # @return [Whop_sdk::Types::Payment]
      def create(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "payments",
          body: Whop_sdk::Payments::Types::CreatePaymentsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Payment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Totals up the same payments the list returns, so you can build status tabs and filter options without paging
      # through them. Takes the same filters as List Payments.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Whop_sdk::Payments::Types::SummaryPaymentsRequestGroupsItem, nil] :groups
      # @option params [String, nil] :account_id
      # @option params [Whop_sdk::Payments::Types::SummaryPaymentsRequestStatusesItem, nil] :statuses
      # @option params [Whop_sdk::Payments::Types::SummaryPaymentsRequestSubstatusesItem, nil] :substatuses
      # @option params [Whop_sdk::Payments::Types::SummaryPaymentsRequestBillingReasonsItem, nil] :billing_reasons
      # @option params [String, nil] :currencies
      # @option params [Integer, nil] :min_amount
      # @option params [Integer, nil] :max_amount
      # @option params [String, nil] :variant_ids
      # @option params [String, nil] :product_ids
      # @option params [Whop_sdk::Payments::Types::SummaryPaymentsRequestPaymentMethodsItem, nil] :payment_methods
      # @option params [Whop_sdk::Payments::Types::SummaryPaymentsRequestTrackingStatesItem, nil] :tracking_states
      # @option params [String, nil] :created_after
      # @option params [String, nil] :created_before
      # @option params [String, nil] :refunded_after
      # @option params [String, nil] :refunded_before
      # @option params [String, nil] :dispute_alerted_after
      # @option params [String, nil] :dispute_alerted_before
      # @option params [String, nil] :dispute_created_after
      # @option params [String, nil] :dispute_created_before
      # @option params [String, nil] :query
      # @option params [Boolean, nil] :include_subaccounts
      #
      # @example
      #   client.payments.summary(
      #     currencies: ["usd"],
      #     min_amount: 995,
      #     max_amount: 995,
      #     variant_ids: ["plan_xxxxxxxxxxxxx"],
      #     product_ids: ["prod_xxxxxxxxxxxxx"]
      #   )
      #
      # @return [Whop_sdk::Payments::Types::SummaryPaymentsResponse]
      def summary(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["groups"] = params[:groups] if params.key?(:groups)
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["statuses"] = params[:statuses] if params.key?(:statuses)
        query_params["substatuses"] = params[:substatuses] if params.key?(:substatuses)
        query_params["billing_reasons"] = params[:billing_reasons] if params.key?(:billing_reasons)
        query_params["currencies"] = params[:currencies] if params.key?(:currencies)
        query_params["min_amount"] = params[:min_amount] if params.key?(:min_amount)
        query_params["max_amount"] = params[:max_amount] if params.key?(:max_amount)
        query_params["variant_ids"] = params[:variant_ids] if params.key?(:variant_ids)
        query_params["product_ids"] = params[:product_ids] if params.key?(:product_ids)
        query_params["payment_methods"] = params[:payment_methods] if params.key?(:payment_methods)
        query_params["tracking_states"] = params[:tracking_states] if params.key?(:tracking_states)
        query_params["created_after"] = params[:created_after] if params.key?(:created_after)
        query_params["created_before"] = params[:created_before] if params.key?(:created_before)
        query_params["refunded_after"] = params[:refunded_after] if params.key?(:refunded_after)
        query_params["refunded_before"] = params[:refunded_before] if params.key?(:refunded_before)
        query_params["dispute_alerted_after"] = params[:dispute_alerted_after] if params.key?(:dispute_alerted_after)
        query_params["dispute_alerted_before"] = params[:dispute_alerted_before] if params.key?(:dispute_alerted_before)
        query_params["dispute_created_after"] = params[:dispute_created_after] if params.key?(:dispute_created_after)
        query_params["dispute_created_before"] = params[:dispute_created_before] if params.key?(:dispute_created_before)
        query_params["query"] = params[:query] if params.key?(:query)
        query_params["include_subaccounts"] = params[:include_subaccounts] if params.key?(:include_subaccounts)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "payments/summary",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Payments::Types::SummaryPaymentsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns one payment, including every purchased line item with its quantity and subtotal. Related records are ids
      # — resolve a variant, membership, member or shipment on its own endpoint, and list this payment's refunds,
      # disputes or Resolution Center cases with `?payment_id=`. A buyer can retrieve their own payment with a user
      # credential; it leaves out the account's side of the payment, as the list does.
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
      #   client.payments.retrieve(id: "id")
      #
      # @return [Whop_sdk::Types::Payment]
      def retrieve(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "payments/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Payment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Updates a payment's `shipping_address`, `return_url`, `line_items` or `metadata`. On a paid payment with a
      # shipping address, a line can move to another variant of the same product at the same price. The charge doesn't
      # change. The shipping address and lines can change only in the 30 minutes after the membership's first paid
      # payment. An in-person payment that the reader has not collected adds new text `metadata` keys, such as the file
      # of the buyer's signature, with only `payment:charge`.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Payments::Types::UpdatePaymentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.payments.update(id: "id")
      #
      # @return [Whop_sdk::Types::Payment]
      def update(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Payments::Types::UpdatePaymentsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "PATCH",
          path: "payments/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Payment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Attaches the buyer's email address to an in-person payment after the card was tapped. When the payment is
      # `paid`, Whop sends its order confirmation email to the buyer. When the email belongs to a Whop account, the
      # payment and any membership move to that account. Otherwise the anonymous in-person customer takes the email, and
      # a membership sends its `membership.activated` webhook again. The request is refused for a payment taken online,
      # and for a payment that the buyer's card already linked to their Whop account. A retry with the same
      # `Idempotency-Key` returns the first response. A retry with a new key sends the email again.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Payments::Types::AttachBuyerPaymentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.payments.attach_buyer(id: "id")
      #
      # @return [Whop_sdk::Types::PaymentStatus]
      def attach_buyer(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Payments::Types::AttachBuyerPaymentsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "payments/#{URI.encode_uri_component(params[:id].to_s)}/attach_buyer",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::PaymentStatus.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Captures a card payment created with `capture: false` for its `total`. The payment must still be in
      # `requires_capture` before `capture_expires_at`. An in-person payment's total can move away from its authorized
      # amount when its line items change after the card was authorized. Above it, Whop captures the difference where
      # the payment processor allows it for the merchant's category. Otherwise Whop raises the authorization first, and
      # the card can decline that. Capturing more or less than the authorized amount is off by default. Contact Whop
      # support to turn it on for your account. Multiple captures are not supported.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Payments::Types::CapturePaymentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.payments.capture(id: "id")
      #
      # @return [Whop_sdk::Types::PaymentStatus]
      def capture(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Payments::Types::CapturePaymentsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "payments/#{URI.encode_uri_component(params[:id].to_s)}/capture",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::PaymentStatus.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns the fee breakdown of one payment — Whop's fee, processing, affiliate and other lines — each in the
      # currency it was collected in and converted to the payment's settlement currency. The list is complete in one
      # page.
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
      #   client.payments.list_fees(id: "id")
      #
      # @return [Whop_sdk::Payments::Types::ListFeesPaymentsResponse]
      def list_fees(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "payments/#{URI.encode_uri_component(params[:id].to_s)}/fees",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Payments::Types::ListFeesPaymentsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Generates the payment's receipt (invoice) as a PDF and returns a short-lived link to download it. Each call
      # generates a new file and link, so this endpoint does not replay `Idempotency-Key` responses.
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
      #   client.payments.generate_pdf(id: "id")
      #
      # @return [Whop_sdk::Types::PaymentPdf]
      def generate_pdf(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "payments/#{URI.encode_uri_component(params[:id].to_s)}/generate_pdf",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::PaymentPdf.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Refunds all or part of a payment through the processor that charged it, and updates its membership to match. The
      # buyer is emailed, the affiliate commission on the payment is clawed back, and any open Resolution Center case on
      # the payment is closed.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Payments::Types::RefundPaymentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.payments.refund(id: "id")
      #
      # @return [Whop_sdk::Types::Payment]
      def refund(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Payments::Types::RefundPaymentsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "payments/#{URI.encode_uri_component(params[:id].to_s)}/refund",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Payment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Charges an unpaid payment again with its original payment method and variant. A payment can typically be retried
      # once, and only while its membership is active, trialing or past due, or when it is a membership's failed first
      # payment.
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
      #   client.payments.retry_(id: "id")
      #
      # @return [Whop_sdk::Types::Payment]
      def retry_(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "payments/#{URI.encode_uri_component(params[:id].to_s)}/retry",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Payment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Voids or cancels an eligible payment. The request is rejected if the payment is no longer eligible. Some
      # processors confirm the release of a card authorization asynchronously: the payment is then returned still
      # `authorized`, and a `payment.canceled` webhook follows once the hold is released. An in-person payment that the
      # reader has not collected needs only `payment:charge`.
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
      #   client.payments.void(id: "id")
      #
      # @return [Whop_sdk::Types::Payment]
      def void(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "payments/#{URI.encode_uri_component(params[:id].to_s)}/void",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Payment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Charges the saved card again, with the buyer present, for a payment their bank declined until they authenticate
      # (such as with 3DS). Retrieve the payment afterward to get the bank's challenge from `next_action`; once the
      # buyer completes it, they land on `return_url`, or on Whop's hosted verification page if none was given. Only the
      # buyer can call this, with the payment's `client_secret` in the body, an OAuth token for their own account with
      # the `member:payment_methods:use` scope, or the token from a verified `payment` session intent. An API key gets a
      # `403`. Has no effect on a payment that is not waiting on authentication.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Payments::Types::ResumePaymentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :payment_id
      #
      # @example
      #   client.payments.resume(payment_id: "payment_id")
      #
      # @return [Whop_sdk::Types::PaymentStatus]
      def resume(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Payments::Types::ResumePaymentsRequest.new(params).to_h
        non_body_param_names = %w[payment_id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "payments/#{URI.encode_uri_component(params[:payment_id].to_s)}/resume",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::PaymentStatus.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes where the buyer lands after completing an off-site step, up until they return. Accepts either a secret
      # key or the payment's own `client_secret` in the body, so the surface that knows the final destination can set
      # it.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Payments::Types::UpdateReturnURLPaymentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :payment_id
      #
      # @example
      #   client.payments.update_return_url(
      #     payment_id: "payment_id",
      #     return_url: "https://shinetime.example/checkout/thanks"
      #   )
      #
      # @return [Whop_sdk::Types::PaymentStatus]
      def update_return_url(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Payments::Types::UpdateReturnURLPaymentsRequest.new(params).to_h
        non_body_param_names = %w[payment_id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "PATCH",
          path: "payments/#{URI.encode_uri_component(params[:payment_id].to_s)}/return_url",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::PaymentStatus.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieves how far a payment has got and what the buyer must do next, if anything. A payment is collected in the
      # background, so poll this rather than reading the create response. Accepts either a secret key or the payment's
      # own `client_secret` as a query parameter, so the surface collecting the payment can poll it directly.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :payment_id
      # @option params [String, nil] :client_secret
      #
      # @example
      #   client.payments.retrieve_status(payment_id: "payment_id")
      #
      # @return [Whop_sdk::Types::PaymentStatus]
      def retrieve_status(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["client_secret"] = params[:client_secret] if params.key?(:client_secret)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "payments/#{URI.encode_uri_component(params[:payment_id].to_s)}/status",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::PaymentStatus.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # @return [Whop_sdk::Direct::Client]
      def direct
        @direct ||= Whop_sdk::Payments::Direct::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Whop_sdk::LevelsRebate::Client]
      def levels_rebate
        @levels_rebate ||= Whop_sdk::Payments::LevelsRebate::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end
    end
  end
end
