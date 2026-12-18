# frozen_string_literal: true

module Whop_sdk
  module Memberships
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

      # Lists every membership the caller can read: an account API key its account's; a user credential their own plus
      # those of every account they manage. `account_id` and `user_id` only narrow that list — values outside the
      # caller's reach return fewer results, not an error.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :account_id
      # @option params [String, nil] :user_id
      # @option params [String, nil] :member_id
      # @option params [String, nil] :external_account
      # @option params [Whop_sdk::Memberships::Types::ListMembershipsRequestStatus, nil] :status
      # @option params [Whop_sdk::Memberships::Types::ListMembershipsRequestStatusesItem, nil] :statuses
      # @option params [String, nil] :product_id
      # @option params [String, nil] :product_ids
      # @option params [String, nil] :variant_id
      # @option params [String, nil] :variant_ids
      # @option params [String, nil] :promo_code_ids
      # @option params [String, nil] :created_after
      # @option params [String, nil] :created_before
      # @option params [Whop_sdk::Memberships::Types::ListMembershipsRequestOrder, nil] :order
      # @option params [Whop_sdk::Memberships::Types::ListMembershipsRequestDirection, nil] :direction
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [Integer, nil] :last
      # @option params [String, nil] :before
      # @option params [Boolean, nil] :include_total_count
      #
      # @example
      #   client.memberships.list(
      #     external_account: "discord_123456789012345678",
      #     product_ids: ["prod_xxxxxxxxxxxxx"],
      #     variant_ids: ["plan_xxxxxxxxxxxxx"],
      #     promo_code_ids: ["promo_xxxxxxxxxxxxxx"]
      #   )
      #
      # @return [Whop_sdk::Memberships::Types::ListMembershipsResponse]
      def list(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["user_id"] = params[:user_id] if params.key?(:user_id)
        query_params["member_id"] = params[:member_id] if params.key?(:member_id)
        query_params["external_account"] = params[:external_account] if params.key?(:external_account)
        query_params["status"] = params[:status] if params.key?(:status)
        query_params["statuses"] = params[:statuses] if params.key?(:statuses)
        query_params["product_id"] = params[:product_id] if params.key?(:product_id)
        query_params["product_ids"] = params[:product_ids] if params.key?(:product_ids)
        query_params["variant_id"] = params[:variant_id] if params.key?(:variant_id)
        query_params["variant_ids"] = params[:variant_ids] if params.key?(:variant_ids)
        query_params["promo_code_ids"] = params[:promo_code_ids] if params.key?(:promo_code_ids)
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
            path: "memberships",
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
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::Memberships::Types::ListMembershipsResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Adds a member of the account to a free variant without checkout, and returns the new membership. The user must
      # already be a member of the variant's account. Users banned from the account or the product cannot be added.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Memberships::Types::CreateMembershipsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.memberships.create(
      #     user_id: "user_xxxxxxxxxxxxxx",
      #     variant_id: "plan_xxxxxxxxxxxxxx"
      #   )
      #
      # @return [Whop_sdk::Types::Membership]
      def create(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "memberships",
          body: Whop_sdk::Memberships::Types::CreateMembershipsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Membership.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Emails one recipient an invitation to a free variant's membership. The invitation is bound to that recipient;
      # after signing in, accepting it immediately grants the membership without checkout. This Experimental endpoint is
      # available only to accounts enabled for membership invitations.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Memberships::Types::InviteMembershipsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.memberships.invite(variant_id: "plan_xxxxxxxxxxxxxx")
      #
      # @return [Whop_sdk::Memberships::Types::InviteMembershipsResponse]
      def invite(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "memberships/invite",
          body: Whop_sdk::Memberships::Types::InviteMembershipsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Memberships::Types::InviteMembershipsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieves a membership by ID or license key. Accessible to the account and to the membership's own user.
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
      #   client.memberships.retrieve(id: "id")
      #
      # @return [Whop_sdk::Types::Membership]
      def retrieve(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "memberships/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Membership.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Updates a membership's metadata, scheduled variant change, scheduled cancellation, payment method, renewal
      # cadence, next renewal date, or renewal price.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Memberships::Types::UpdateMembershipsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.memberships.update(
      #     id: "id",
      #     billing_period_days: 45
      #   )
      #
      # @return [Whop_sdk::Types::Membership]
      def update(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Memberships::Types::UpdateMembershipsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "PATCH",
          path: "memberships/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Membership.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Applies a promo code to an `active` or `trialing` membership that has no promo code and exactly one recurring
      # item. It works for Stripe-billed memberships and memberships billed by Whop's billing engine. The discount lands
      # on the next invoice and follows the code's duration (`once`, `repeating`, or `forever`). The membership's buyer
      # can apply only the `code` in the membership's `cancel_discount`, when they accept it instead of canceling. A
      # buyer's scoped token needs `membership:cancel`. Returns a `cancel_discount_unavailable` error when the
      # membership has no cancellation discount to apply. Returns a `cancel_discount_changed` conflict when the
      # membership's cancellation discount is no longer the one sent.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Memberships::Types::ApplyPromoCodeMembershipsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.memberships.apply_promo_code(
      #     id: "id",
      #     promo_code: "STAY40"
      #   )
      #
      # @return [Whop_sdk::Types::Membership]
      def apply_promo_code(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Memberships::Types::ApplyPromoCodeMembershipsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "memberships/#{URI.encode_uri_component(params[:id].to_s)}/apply_promo_code",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Membership.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Assigns an affiliate to a membership and pays them the commission you set on its future payments; past payments
      # are not recalculated. A user who is not yet an affiliate of your account becomes one, which also requires
      # `affiliate:create`. Send a new `commission_type` or `commission_value` for the membership's current affiliate to
      # change their commission; a membership that already has a different affiliate returns a conflict. Works for
      # active or trialing memberships with one recurring variant that bill through Stripe or Whop's billing engine, and
      # not for marketplace memberships, paused payments, or a scheduled cancellation. You cannot assign yourself.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Memberships::Types::AssignAffiliateMembershipsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.memberships.assign_affiliate(
      #     id: "id",
      #     commission_type: "flat_fee",
      #     commission_value: 5,
      #     email: "affiliate@example.com"
      #   )
      #
      # @return [Whop_sdk::Types::Membership]
      def assign_affiliate(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Memberships::Types::AssignAffiliateMembershipsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "memberships/#{URI.encode_uri_component(params[:id].to_s)}/assign_affiliate",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Membership.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Cancels a membership now and revokes access. To cancel at the end of the current billing period, or to undo a
      # pending cancellation, send `cancel_at_period_end` to `PATCH /memberships/:id` instead. Buyers cannot cancel
      # buy-now-pay-later (`splitit`, `sezzle`) or non-trial split-pay memberships.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Memberships::Types::CancelMembershipsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.memberships.cancel(id: "id")
      #
      # @return [Whop_sdk::Types::Membership]
      def cancel(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Memberships::Types::CancelMembershipsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "memberships/#{URI.encode_uri_component(params[:id].to_s)}/cancel",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Membership.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Immediately switches an active or trialing membership to another recurring variant on the same account. The new
      # variant must use the same currency and billing period. It must have no initial price and must have unlimited
      # stock. The membership keeps its renewal date and affiliate. A request with charge_now requires payment:charge
      # and a saved card that can be charged without an authentication challenge. Clear any scheduled variant change
      # before using charge_now. For charge_now, an active discount must be a permanent percentage discount that applies
      # to both variants. Whop prorates the difference between discounted prices and keeps the discount at renewal. A
      # 202 response means a prorated payment was created. Poll the membership to track the outcome in
      # `latest_variant_change`. A higher renewal price without a proration charge requires advance notice. An immediate
      # change with none clears any scheduled change. To switch at renewal, update scheduled_variant_id on the
      # membership.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Memberships::Types::ChangeVariantMembershipsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.memberships.change_variant(
      #     id: "id",
      #     variant_id: "plan_xxxxxxxxxxxxxx"
      #   )
      #
      # @return [Whop_sdk::Types::Membership]
      def change_variant(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Memberships::Types::ChangeVariantMembershipsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "memberships/#{URI.encode_uri_component(params[:id].to_s)}/change_variant",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Membership.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Adds free days to a membership, extending its current billing period, expiration date, or trial depending on the
      # plan type.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Memberships::Types::ExtendMembershipsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.memberships.extend_(
      #     id: "id",
      #     days: 7
      #   )
      #
      # @return [Whop_sdk::Types::Membership]
      def extend_(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Memberships::Types::ExtendMembershipsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "memberships/#{URI.encode_uri_component(params[:id].to_s)}/extend",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Membership.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Pauses a membership's recurring payment collection. The customer keeps access but is not charged until the
      # membership is resumed.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Memberships::Types::PauseMembershipsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.memberships.pause(id: "id")
      #
      # @return [Whop_sdk::Types::Membership]
      def pause(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Memberships::Types::PauseMembershipsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "memberships/#{URI.encode_uri_component(params[:id].to_s)}/pause",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Membership.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Restores access to a `canceled` or `expired` membership that contains only one-time purchases and sets its
      # `status` to `completed`. Lifetime memberships regain lifetime access; for memberships with an expiration, `days`
      # sets the new `current_period_end`. Active and recurring memberships cannot be reactivated.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Memberships::Types::ReactivateMembershipsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.memberships.reactivate(id: "id")
      #
      # @return [Whop_sdk::Types::Membership]
      def reactivate(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Memberships::Types::ReactivateMembershipsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "memberships/#{URI.encode_uri_component(params[:id].to_s)}/reactivate",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Membership.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Resumes a previously paused membership's recurring payment collection. Billing resumes on the next cycle.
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
      #   client.memberships.resume(id: "id")
      #
      # @return [Whop_sdk::Types::Membership]
      def resume(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "memberships/#{URI.encode_uri_component(params[:id].to_s)}/resume",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Membership.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Re-runs access fulfillment for a membership: recomputes the member's content access on Whop, re-validates their
      # Discord link (re-adding them to the server and re-assigning roles if needed), and re-fulfills TradingView
      # indicator access. Telegram access is invite-based and is not resynced. The work runs in the background and the
      # outcome is written to the membership's logs.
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
      #   client.memberships.resync_access(id: "id")
      #
      # @return [Whop_sdk::Types::Membership]
      def resync_access(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "memberships/#{URI.encode_uri_component(params[:id].to_s)}/resync_access",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Membership.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Creates a one-use transfer URL for a membership. Opening the URL while logged into a different Whop account
      # claims the membership onto that account. The membership's buyer can generate a link for their own membership
      # with `membership:transfer` when the product allows transfers and the membership is `trialing`, `active`, or
      # `completed`. An account credential with `membership:update` bypasses both restrictions.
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
      #   client.memberships.transfer(id: "id")
      #
      # @return [Whop_sdk::Memberships::Types::TransferMembershipsResponse]
      def transfer(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "memberships/#{URI.encode_uri_component(params[:id].to_s)}/transfer",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Memberships::Types::TransferMembershipsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
