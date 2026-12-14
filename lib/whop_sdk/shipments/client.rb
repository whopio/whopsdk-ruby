# frozen_string_literal: true

module Whop_sdk
  module Shipments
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

      # Lists an account's shipments. With `user_id` set to `me`, lists the shipments of the payments the authenticated
      # user made instead.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :account_id
      # @option params [Whop_sdk::Shipments::Types::ListShipmentsRequestStatus, nil] :status
      # @option params [String, nil] :payment_id
      # @option params [String, nil] :membership_id
      # @option params [String, nil] :user_id
      # @option params [String, nil] :created_before
      # @option params [String, nil] :created_after
      # @option params [Whop_sdk::Shipments::Types::ListShipmentsRequestOrder, nil] :order
      # @option params [Whop_sdk::Shipments::Types::ListShipmentsRequestDirection, nil] :direction
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [Integer, nil] :last
      # @option params [String, nil] :before
      #
      # @example
      #   client.shipments.list(
      #     payment_id: ["pay_xxxxxxxxxxxxxx"],
      #     membership_id: "mem_xxxxxxxxxxxxxx",
      #     user_id: "me"
      #   )
      #
      # @return [Whop_sdk::Shipments::Types::ListShipmentsResponse]
      def list(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["status"] = params[:status] if params.key?(:status)
        query_params["payment_id"] = params[:payment_id] if params.key?(:payment_id)
        query_params["membership_id"] = params[:membership_id] if params.key?(:membership_id)
        query_params["user_id"] = params[:user_id] if params.key?(:user_id)
        query_params["created_before"] = params[:created_before] if params.key?(:created_before)
        query_params["created_after"] = params[:created_after] if params.key?(:created_after)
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
            path: "shipments",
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
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::Shipments::Types::ListShipmentsResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Creates a shipment with an external tracking number or a Whop label. For a Whop label, pass `label.rate_id` and
      # the same lines you quoted. Use `label.variant_id` and `label.seller_account_id` for the payment element. Create
      # the checkout session with `label.checkout_configuration_id` to link the payment to this shipment. An unpaid
      # shipment expires after an hour. The box carries the named lines, such as part of an order, or a checkout and its
      # add-ons. All lines must be on paid payments of one order: one membership, or one payment without a membership.
      # The shipment lists each payment it carries in `payment_ids`. When the account already has a box with this
      # tracking number on the same order, the lines join that shipment. For a line that shipment already carries, a
      # request without `quantity` adds the units left to ship. A request with `quantity` leaves that line as it is, so
      # a repeated request changes nothing. To change a line's units, update the shipment. Otherwise each call creates a
      # new shipment and never replaces tracking. One tracking number can cover up to 50 orders. A line item whose `id`
      # is `null` can't be shipped.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Shipments::Types::CreateShipmentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.shipments.create(
      #     label: {},
      #     line_items: [{
      #       line_item_id: "li_xxxxxxxxxxxxxx"
      #     }]
      #   )
      #
      # @return [Whop_sdk::Types::Shipment]
      def create(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "shipments",
          body: Whop_sdk::Shipments::Types::CreateShipmentsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Shipment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Finds the delivery for a purchase from an account with customer tracking turned on, using exactly one order or
      # tracking number plus the buyer's current receipt email. No authentication is required and no sign-in or session
      # is created. Email matching ignores case and surrounding whitespace, but dots and +tags must match. Every miss
      # returns the same 404: an unknown account, tracking turned off, a wrong number or email, an unpaid order or a
      # purchase with nothing to ship. `shipment` is `null` while a paid physical purchase has no tracking yet, unless
      # it has been fully refunded. Limited to 10 attempts per hour per order or tracking number within the account, and
      # 30 attempts per five minutes per client IP and per email within the account. Responses are never cached or
      # replayed with Idempotency-Key.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Shipments::Types::LookupShipmentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.shipments.lookup(
      #     account_id: "biz_xxxxxxxxxxxxxx",
      #     email: "marcus@shinetime.example"
      #   )
      #
      # @return [Whop_sdk::Types::ShipmentLookup]
      def lookup(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "shipments/lookup",
          body: Whop_sdk::Shipments::Types::LookupShipmentsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::ShipmentLookup.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Quotes rates to the shipping address without reserving items or charging for a label. Pass either `line_items`
      # or `shipment_id`. Pass the selected `id` as `label.rate_id` to create or update the shipment within 30 minutes.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Shipments::Types::CreateQuoteShipmentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.shipments.create_quote(
      #     parcel: {
      #       dimension_unit: "in",
      #       height: 4,
      #       length: 6,
      #       weight: 16,
      #       weight_unit: "oz",
      #       width: 6
      #     },
      #     ship_from: {
      #       city: "San Francisco",
      #       country: "US",
      #       line1: "1 Market St",
      #       name: "Shop",
      #       postal_code: "94105",
      #       state: "CA"
      #     }
      #   )
      #
      # @return [Whop_sdk::Shipments::Types::CreateQuoteShipmentsResponse]
      def create_quote(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "shipments/quotes",
          body: Whop_sdk::Shipments::Types::CreateQuoteShipmentsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Shipments::Types::CreateQuoteShipmentsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieves a shipment by its ID, or by the ID of the payment it fulfills.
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
      #   client.shipments.retrieve(id: "id")
      #
      # @return [Whop_sdk::Types::Shipment]
      def retrieve(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "shipments/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Shipment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Updates a shipment's label or contents. Pass `label.rate_id` from a quote for this shipment to request a Whop
      # label. A new rate replaces any unpaid checkout. If the checkout expires, the previous external label returns.
      # Update the contents separately before requesting a quote. A new tracking number re-tracks the shipment with the
      # carrier. It is refused when another shipment of the same order already has that number. One tracking number can
      # cover up to 50 orders. Pass `line_items` to replace what the box carries.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Shipments::Types::UpdateShipmentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.shipments.update(id: "id")
      #
      # @return [Whop_sdk::Types::Shipment]
      def update(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Shipments::Types::UpdateShipmentsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "PATCH",
          path: "shipments/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Shipment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Voids a purchased label that the carrier has not scanned yet. The label's payment is refunded and the shipment
      # is cancelled and removed. Needs the same permission as buying the label.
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
      #   client.shipments.void_label(id: "id")
      #
      # @return [Whop_sdk::Types::Shipment]
      def void_label(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "shipments/#{URI.encode_uri_component(params[:id].to_s)}/void_label",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Shipment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
