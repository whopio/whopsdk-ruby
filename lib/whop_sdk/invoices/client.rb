# frozen_string_literal: true

module Whop_sdk
  module Invoices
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

      # Lists receipt-backed invoices for accounts the caller can read. Legacy invoices are excluded.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :account_id
      # @option params [Whop_sdk::Invoices::Types::ListInvoicesRequestStatus, nil] :status
      # @option params [Whop_sdk::Invoices::Types::ListInvoicesRequestStatusesItem, nil] :statuses
      # @option params [Boolean, nil] :overdue
      # @option params [Boolean, nil] :scheduled
      # @option params [String, nil] :member_id
      # @option params [String, nil] :product_id
      # @option params [String, nil] :variant_id
      # @option params [String, nil] :query
      # @option params [String, nil] :created_after
      # @option params [String, nil] :created_before
      # @option params [Whop_sdk::Invoices::Types::ListInvoicesRequestOrder, nil] :order
      # @option params [Whop_sdk::Invoices::Types::ListInvoicesRequestDirection, nil] :direction
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [Integer, nil] :last
      # @option params [String, nil] :before
      # @option params [Boolean, nil] :include_total_count
      #
      # @example
      #   client.invoices.list
      #
      # @return [Whop_sdk::Invoices::Types::ListInvoicesResponse]
      def list(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["status"] = params[:status] if params.key?(:status)
        query_params["statuses"] = params[:statuses] if params.key?(:statuses)
        query_params["overdue"] = params[:overdue] if params.key?(:overdue)
        query_params["scheduled"] = params[:scheduled] if params.key?(:scheduled)
        query_params["member_id"] = params[:member_id] if params.key?(:member_id)
        query_params["product_id"] = params[:product_id] if params.key?(:product_id)
        query_params["variant_id"] = params[:variant_id] if params.key?(:variant_id)
        query_params["query"] = params[:query] if params.key?(:query)
        query_params["created_after"] = params[:created_after] if params.key?(:created_after)
        query_params["created_before"] = params[:created_before] if params.key?(:created_before)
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
            path: "invoices",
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
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::Invoices::Types::ListInvoicesResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Creates a draft invoice backed by a receipt, with saved items, quantities, prices, and recipients. Issue the
      # draft to resolve final tax and open the invoice. The pay_ ID stays the same when paid. Needs `invoice:create` or
      # `payment:charge`; a `payment_method_id` needs `payment:charge`.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Invoices::Types::CreateInvoicesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.invoices.create(
      #     account_id: "biz_xxxxxxxxxxxxxx",
      #     items: [{}]
      #   )
      #
      # @return [Whop_sdk::Types::Invoice]
      def create(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "invoices",
          body: Whop_sdk::Invoices::Types::CreateInvoicesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Invoice.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieves a receipt-backed invoice by its pay_ ID.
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
      #   client.invoices.retrieve(id: "id")
      #
      # @return [Whop_sdk::Types::Invoice]
      def retrieve(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "invoices/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Invoice.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a draft or void invoice. A deleted invoice no longer appears in invoice or payment lists, and its ID
      # returns a `404`. Deleting can't be undone. `invoice:create` can delete only a draft that has no
      # `payment_method_id` and was never sent as a quote. Void an open invoice before you delete it. A draft with a
      # scheduled send or charge must be unscheduled first. A draft renewal invoice can't be deleted, and neither can a
      # void invoice that collected money or still awaits a bank wire. The invoice's `deletable` field is `true` when
      # this call can delete it.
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
      #   client.invoices.delete(id: "id")
      #
      # @return [Whop_sdk::Invoices::Types::DeleteInvoicesResponse]
      def delete(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "DELETE",
          path: "invoices/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Invoices::Types::DeleteInvoicesResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Updates draft invoice items and billing fields. Updates of only `recipient_emails`, `memo`, `bill_to_name`, and
      # `reminders_enabled` are also allowed on unpaid invoices. The customer is set when the draft is created and can't
      # change. To bill someone else, first void the draft. Then create a new invoice. Edit customer contact details
      # through the member API. A draft with no saved payment method and no scheduled send needs `invoice:update`,
      # `invoice:create`, or `payment:charge`. Every other update, and setting `payment_method_id`, needs
      # `payment:charge`.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Invoices::Types::UpdateInvoicesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.invoices.update(id: "id")
      #
      # @return [Whop_sdk::Types::Invoice]
      def update(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Invoices::Types::UpdateInvoicesRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "PATCH",
          path: "invoices/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Invoice.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Charges an open invoice now to one of its customer's saved payment methods, canceling any charge scheduled for
      # later. The charge completes asynchronously: the invoice becomes `paid`, or, if declined, stays `open` and its
      # recipients are emailed the `checkout_link`. Refused for drafts and while another payment is in progress.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Invoices::Types::ChargeInvoicesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.invoices.charge(id: "id")
      #
      # @return [Whop_sdk::Types::Invoice]
      def charge(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Invoices::Types::ChargeInvoicesRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "invoices/#{URI.encode_uri_component(params[:id].to_s)}/charge",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Invoice.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Generates the invoice as a PDF and returns a short-lived link to download it. A draft shows its estimated
      # totals. The buyer's name and email need `member:basic:read` and `member:email:read`, and the Pay now link on an
      # open invoice needs `payment:charge`, or `invoice:create` or `invoice:update` when it has no `payment_method_id`.
      # Each call generates a new file and link, so this endpoint does not replay `Idempotency-Key` responses.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Invoices::Types::GeneratePdfInvoicesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.invoices.generate_pdf(id: "id")
      #
      # @return [Whop_sdk::Types::InvoicePdf]
      def generate_pdf(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Invoices::Types::GeneratePdfInvoicesRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "invoices/#{URI.encode_uri_component(params[:id].to_s)}/generate_pdf",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::InvoicePdf.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Resolves final tax and opens a draft invoice without emailing it. An invoice with a `payment_method_id` is
      # charged to it off-session, as `POST /payments` charges a saved payment method: at `charge_at` if given,
      # otherwise on `due_at` while it is still ahead, otherwise right away (see `scheduled_charge_at`). With a future
      # `due_at` and no `charge_at`, the customer is charged on the due date without being emailed first. Issuing an
      # open invoice again retains its totals and charges nothing.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Invoices::Types::IssueInvoicesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.invoices.issue(id: "id")
      #
      # @return [Whop_sdk::Types::Invoice]
      def issue(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Invoices::Types::IssueInvoicesRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "invoices/#{URI.encode_uri_component(params[:id].to_s)}/issue",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Invoice.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Marks an open invoice as uncollectible. Its checkout link stops working.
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
      #   client.invoices.mark_uncollectible(id: "id")
      #
      # @return [Whop_sdk::Types::Invoice]
      def mark_uncollectible(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "invoices/#{URI.encode_uri_component(params[:id].to_s)}/mark_uncollectible",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Invoice.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Issues a draft and emails it to its recipients, with reminders after the due date. A draft with no
      # `payment_method_id` needs `invoice:update`, `invoice:create`, or `payment:charge`, and is never charged. A draft
      # with a `payment_method_id` needs `payment:charge`: with a `charge_at`, or when its `due_at` is still ahead, it
      # is emailed now and charged to that method at that time (see `scheduled_charge_at`); otherwise it is charged
      # right away instead of emailed. Voiding the invoice, marking it uncollectible, or paying it first cancels the
      # scheduled charge, and its recipients get the payment link if a charge fails. Sending an open invoice needs
      # `payment:charge` and emails it again, up to three emails a day including the first send. With `send_at`, the
      # draft is sent at that time instead, and cannot be edited, except its recipients, until it is sent or
      # unscheduled. Each email, reminders included, is sent separately to the customer email shown on the invoice and
      # to each address in `recipient_emails`, so recipients never see each other's addresses. With `send_as` set to
      # `quote`, the draft is emailed as a quote with a link to view it, and it stays a draft. It can still be edited,
      # it cannot be paid, and nothing is charged. A draft sent as a quote is not issued automatically on its `due_at`.
      # The link stops working when the invoice is paid, void, or deleted. Send the quote again after an edit. A draft
      # can be sent as a quote up to five times a day. A quote cannot use `send_at`, `charge_at`, or
      # `collection_method`.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Invoices::Types::SendInvoicesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.invoices.send_(id: "id")
      #
      # @return [Whop_sdk::Types::Invoice]
      def send_(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Invoices::Types::SendInvoicesRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "invoices/#{URI.encode_uri_component(params[:id].to_s)}/send",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Invoice.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Cancels a draft's scheduled send, so it can be edited again. An invoice with no scheduled send is returned
      # unchanged. A draft with no `payment_method_id` needs `invoice:update`, `invoice:create`, or `payment:charge`;
      # any other invoice needs `payment:charge`.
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
      #   client.invoices.unschedule(id: "id")
      #
      # @return [Whop_sdk::Types::Invoice]
      def unschedule(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "invoices/#{URI.encode_uri_component(params[:id].to_s)}/unschedule",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Invoice.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Voids a draft or unpaid invoice.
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
      #   client.invoices.void(id: "id")
      #
      # @return [Whop_sdk::Types::Invoice]
      def void(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "invoices/#{URI.encode_uri_component(params[:id].to_s)}/void",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Invoice.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # @return [Whop_sdk::Sends::Client]
      def sends
        @sends ||= Whop_sdk::Invoices::Sends::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end
    end
  end
end
