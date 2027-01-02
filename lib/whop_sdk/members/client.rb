# frozen_string_literal: true

module Whop_sdk
  module Members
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

      # Lists the members of an account, including those who have never made a purchase. Members must match every
      # supplied filter. Within each location filter, any listed value matches. Users with missing profile values do not
      # match filters on those values. Location and time zone filters exclude users who hide their location. Profile and
      # spending filters search only the account's newest 90,000 member records, including drafts, before filtering and
      # sorting. With metadata, the smaller metadata limit applies. These searches return a 400 error if they take over
      # 5 seconds.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :account_id
      # @option params [Whop_sdk::Members::Types::ListMembersRequestAccessLevel, nil] :access_level
      # @option params [Whop_sdk::Members::Types::ListMembersRequestStatus, nil] :status
      # @option params [String, nil] :user_ids
      # @option params [String, nil] :countries
      # @option params [String, nil] :states
      # @option params [String, nil] :cities
      # @option params [String, nil] :time_zone
      # @option params [String, nil] :locale
      # @option params [Integer, nil] :usd_total_spent
      # @option params [Integer, nil] :usd_total_spent_min
      # @option params [Integer, nil] :usd_total_spent_max
      # @option params [Whop_sdk::Members::Types::ListMembersRequestMostRecentActionsItem, nil] :most_recent_actions
      # @option params [Whop_sdk::Members::Types::ListMembersRequestInvoiceStatusesItem, nil] :invoice_statuses
      # @option params [Whop_sdk::Members::Types::ListMembersRequestMembershipStatus, nil] :membership_status
      # @option params [String, nil] :product_ids
      # @option params [String, nil] :variant_ids
      # @option params [String, nil] :promo_code_ids
      # @option params [String, nil] :affiliate_id
      # @option params [String, nil] :buyer_account_ids
      # @option params [String, nil] :metadata
      # @option params [Whop_sdk::Members::Types::ListMembersRequestSupportStatus, nil] :support_status
      # @option params [Boolean, nil] :banned
      # @option params [String, nil] :query
      # @option params [String, nil] :created_after
      # @option params [String, nil] :created_before
      # @option params [Whop_sdk::Members::Types::ListMembersRequestOrder, nil] :order
      # @option params [Whop_sdk::Members::Types::ListMembersRequestDirection, nil] :direction
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [Integer, nil] :last
      # @option params [String, nil] :before
      # @option params [Boolean, nil] :include_total_count
      #
      # @example
      #   client.members.list(
      #     user_ids: ["user_xxxxxxxxxxxxxx"],
      #     countries: ["CR"],
      #     states: ["TX"],
      #     cities: ["San José"],
      #     time_zone: "America/Costa_Rica",
      #     locale: "es",
      #     usd_total_spent: 0,
      #     usd_total_spent_min: 10.5,
      #     usd_total_spent_max: 100,
      #     product_ids: ["prod_xxxxxxxxxxxxx"],
      #     variant_ids: ["plan_xxxxxxxxxxxxx"],
      #     promo_code_ids: ["promo_xxxxxxxxxxxx"],
      #     affiliate_id: "aff_xxxxxxxxxxxxxx",
      #     buyer_account_ids: ["biz_xxxxxxxxxxxxxx"]
      #   )
      #
      # @return [Whop_sdk::Members::Types::ListMembersResponse]
      def list(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["access_level"] = params[:access_level] if params.key?(:access_level)
        query_params["status"] = params[:status] if params.key?(:status)
        query_params["user_ids"] = params[:user_ids] if params.key?(:user_ids)
        query_params["countries"] = params[:countries] if params.key?(:countries)
        query_params["states"] = params[:states] if params.key?(:states)
        query_params["cities"] = params[:cities] if params.key?(:cities)
        query_params["time_zone"] = params[:time_zone] if params.key?(:time_zone)
        query_params["locale"] = params[:locale] if params.key?(:locale)
        query_params["usd_total_spent"] = params[:usd_total_spent] if params.key?(:usd_total_spent)
        query_params["usd_total_spent_min"] = params[:usd_total_spent_min] if params.key?(:usd_total_spent_min)
        query_params["usd_total_spent_max"] = params[:usd_total_spent_max] if params.key?(:usd_total_spent_max)
        query_params["most_recent_actions"] = params[:most_recent_actions] if params.key?(:most_recent_actions)
        query_params["invoice_statuses"] = params[:invoice_statuses] if params.key?(:invoice_statuses)
        query_params["membership_status"] = params[:membership_status] if params.key?(:membership_status)
        query_params["product_ids"] = params[:product_ids] if params.key?(:product_ids)
        query_params["variant_ids"] = params[:variant_ids] if params.key?(:variant_ids)
        query_params["promo_code_ids"] = params[:promo_code_ids] if params.key?(:promo_code_ids)
        query_params["affiliate_id"] = params[:affiliate_id] if params.key?(:affiliate_id)
        query_params["buyer_account_ids"] = params[:buyer_account_ids] if params.key?(:buyer_account_ids)
        query_params["metadata"] = params[:metadata] if params.key?(:metadata)
        query_params["support_status"] = params[:support_status] if params.key?(:support_status)
        query_params["banned"] = params[:banned] if params.key?(:banned)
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
            path: "members",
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
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::Members::Types::ListMembersResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Adds a person to an account as a member. If the person is already a member of the account, that member is
      # returned unchanged.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Members::Types::CreateMembersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.members.create(email: "dana@shinetime.example")
      #
      # @return [Whop_sdk::Types::Member]
      def create(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "members",
          body: Whop_sdk::Members::Types::CreateMembersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Member.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieves a member by ID. Accessible to the account and to the member's own user.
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
      #   client.members.retrieve(id: "id")
      #
      # @return [Whop_sdk::Types::Member]
      def retrieve(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "members/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Member.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Updates a member.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Members::Types::UpdateMembersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.members.update(id: "id")
      #
      # @return [Whop_sdk::Types::Member]
      def update(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Members::Types::UpdateMembersRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "PATCH",
          path: "members/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Member.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Bans a member from the account or from one product. A ban from the account stops the member from buying again
      # and ends their memberships. Their memberships end in the background, so the response can still show `status:
      # joined`. Retrieve the member to see `status` change to `left` once every membership has ended. A ban from one
      # product stops them from buying that product. Team members cannot be banned. Banning a member who is already
      # banned from the account, or from the product named, changes nothing.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Members::Types::BanMembersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.members.ban(
      #     id: "id",
      #     custom_reason: "Posted the same link in every channel.",
      #     reason: "spamming"
      #   )
      #
      # @return [Whop_sdk::Types::Member]
      def ban(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Members::Types::BanMembersRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "members/#{URI.encode_uri_component(params[:id].to_s)}/ban",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Member.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Removes a member's bans on the account. The member can buy again. Memberships that the ban ended stay ended.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Members::Types::UnbanMembersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.members.unban(id: "id")
      #
      # @return [Whop_sdk::Types::Member]
      def unban(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Members::Types::UnbanMembersRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "members/#{URI.encode_uri_component(params[:id].to_s)}/unban",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Member.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Unsubscribes a member from the account's marketing communications with the token from their unsubscribe link.
      # Inboxes post here directly for one-click unsubscribe (RFC 8058).
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String] :token
      #
      # @example
      #   client.members.unsubscribe(
      #     id: "id",
      #     token: "token"
      #   )
      #
      # @return [untyped]
      def unsubscribe(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["token"] = params[:token] if params.key?(:token)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "members/#{URI.encode_uri_component(params[:id].to_s)}/unsubscribe",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # @return [Whop_sdk::Logs::Client]
      def logs
        @logs ||= Whop_sdk::Members::Logs::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end

      # @return [Whop_sdk::Notes::Client]
      def notes
        @notes ||= Whop_sdk::Members::Notes::Client.new(client: @client, base_url: @base_url, environment: @environment)
      end
    end
  end
end
