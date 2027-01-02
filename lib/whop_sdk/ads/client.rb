# frozen_string_literal: true

module Whop_sdk
  module Ads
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

      # Reports why a claimed ad or ad group cannot deliver yet, and replaces what the caller reported for it before.
      # The account running the campaign sees each issue, with what to change when it can fix it. An empty `issues` list
      # clears the caller's issues on that object. Issues also clear when the caller's claim ends. Requires a user API
      # key or a user OAuth token with `ad_campaign:update`. A token without that scope gets a 403. Anyone not holding
      # the campaign or a share of it gets a 404.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Ads::Types::ReportIssuesAdsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.ads.report_issues(issues: [{
      #     reason: "content_rejected"
      #   }])
      #
      # @return [Whop_sdk::Ads::Types::ReportIssuesAdsResponse]
      def report_issues(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "ad_issues",
          body: Whop_sdk::Ads::Types::ReportIssuesAdsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Ads::Types::ReportIssuesAdsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Records hourly stats for a claimed ad and credits the caller for the reported spend. Send the ad's totals so far
      # for an hour that has started. They replace what the ad held for that hour. Its ad group's and campaign's hours
      # are rebuilt from their ads. The spend can go up but never down. After the campaign is completed, send
      # impressions, likes, comments, and shares without raising spend. Leave spend out then and Whop keeps the spend
      # already recorded for the hour. A higher spend on a completed campaign is refused. Likes, comments, and shares
      # are zero when left out, which replaces what the hour held. Hours before the caller's first report on the
      # campaign can be reported too. Only an ad with its own image or video can be reported, except on a search
      # campaign. An ad the caller added can be reported once the business approves it. `breakdowns` can split the hour
      # by audience or placement. They show how the hour spent and are never credited on their own. Whop credits the
      # spend you report. Reserve your margin within the budget before you spend on ads. The API allows up to 25% above
      # the daily budget for unexpected overages. That budget is the ad group's daily budget, or the campaign's when the
      # campaign sets it. On a split campaign, it is the caller's held daily share. A report that would go past it is
      # refused, and the error names the most the ad's hour can hold. Requires a user API key or a user OAuth token with
      # `ad_campaign:update`. A token without that scope gets a 403. Anyone not holding the ad's campaign gets a 404.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Ads::Types::ReportStatsAdsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.ads.report_stats(
      #     ad_id: "ad_xxxxxxxxxxxxxx",
      #     hour_started_at: "2026-01-01T12:00:00Z"
      #   )
      #
      # @return [Whop_sdk::Types::AdStat]
      def report_stats(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "ad_stats",
          body: Whop_sdk::Ads::Types::ReportStatsAdsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::AdStat.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the ads for an account, with stats over the requested window.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :account_id
      # @option params [String, nil] :ad_campaign_id
      # @option params [String, nil] :ad_campaign_ids
      # @option params [String, nil] :ad_group_id
      # @option params [String, nil] :ad_group_ids
      # @option params [Whop_sdk::Ads::Types::ListAdsRequestStatus, nil] :status
      # @option params [String, nil] :query
      # @option params [Whop_sdk::Ads::Types::ListAdsRequestOrder, nil] :order
      # @option params [Whop_sdk::Ads::Types::ListAdsRequestDirection, nil] :direction
      # @option params [String, nil] :created_before
      # @option params [String, nil] :created_after
      # @option params [String, nil] :stats_from
      # @option params [String, nil] :stats_to
      # @option params [String, nil] :time_zone
      # @option params [Whop_sdk::Ads::Types::ListAdsRequestAttributionModel, nil] :attribution_model
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [Integer, nil] :last
      # @option params [String, nil] :before
      # @option params [Boolean, nil] :include_total_count
      #
      # @example
      #   client.ads.list(
      #     ad_campaign_ids: ["adcamp_xxxxxxxxxxxxxx"],
      #     ad_group_ids: ["adgrp_xxxxxxxxxxxxxx"]
      #   )
      #
      # @return [Whop_sdk::Ads::Types::ListAdsResponse]
      def list(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["ad_campaign_id"] = params[:ad_campaign_id] if params.key?(:ad_campaign_id)
        query_params["ad_campaign_ids"] = params[:ad_campaign_ids] if params.key?(:ad_campaign_ids)
        query_params["ad_group_id"] = params[:ad_group_id] if params.key?(:ad_group_id)
        query_params["ad_group_ids"] = params[:ad_group_ids] if params.key?(:ad_group_ids)
        query_params["status"] = params[:status] if params.key?(:status)
        query_params["query"] = params[:query] if params.key?(:query)
        query_params["order"] = params[:order] if params.key?(:order)
        query_params["direction"] = params[:direction] if params.key?(:direction)
        query_params["created_before"] = params[:created_before] if params.key?(:created_before)
        query_params["created_after"] = params[:created_after] if params.key?(:created_after)
        query_params["stats_from"] = params[:stats_from] if params.key?(:stats_from)
        query_params["stats_to"] = params[:stats_to] if params.key?(:stats_to)
        query_params["time_zone"] = params[:time_zone] if params.key?(:time_zone)
        query_params["attribution_model"] = params[:attribution_model] if params.key?(:attribution_model)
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
            path: "ads",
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
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::Ads::Types::ListAdsResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Creates an ad in an ad group. Any campaign status other than `draft` launches the campaign, which requires an
      # ads payment method on the account.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Ads::Types::CreateAdsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.ads.create
      #
      # @return [Whop_sdk::Types::Ad]
      def create(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "ads",
          body: Whop_sdk::Ads::Types::CreateAdsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Ad.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieves a single ad with stats over the requested window.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String, nil] :stats_from
      # @option params [String, nil] :stats_to
      # @option params [String, nil] :time_zone
      # @option params [Whop_sdk::Ads::Types::RetrieveAdsRequestAttributionModel, nil] :attribution_model
      #
      # @example
      #   client.ads.retrieve(id: "id")
      #
      # @return [Whop_sdk::Types::Ad]
      def retrieve(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["stats_from"] = params[:stats_from] if params.key?(:stats_from)
        query_params["stats_to"] = params[:stats_to] if params.key?(:stats_to)
        query_params["time_zone"] = params[:time_zone] if params.key?(:time_zone)
        query_params["attribution_model"] = params[:attribution_model] if params.key?(:attribution_model)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "ads/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Ad.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes an ad.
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
      #   client.ads.delete(id: "id")
      #
      # @return [Whop_sdk::Ads::Types::DeleteAdsResponse]
      def delete(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "DELETE",
          path: "ads/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Ads::Types::DeleteAdsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Updates an ad's editable fields.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Ads::Types::UpdateAdsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.ads.update(id: "id")
      #
      # @return [Whop_sdk::Types::Ad]
      def update(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Ads::Types::UpdateAdsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "PATCH",
          path: "ads/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Ad.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Asks Whop to review the ad again. A `website` appeal reviews the ad against its website as it is now. It only
      # applies to an ad held back for something found on its website. An ad can be appealed once an hour.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Ads::Types::AppealAdsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.ads.appeal(
      #     id: "id",
      #     type: "website"
      #   )
      #
      # @return [Whop_sdk::Types::Ad]
      def appeal(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Ads::Types::AppealAdsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "ads/#{URI.encode_uri_component(params[:id].to_s)}/appeal",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Ad.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Approves an ad that another user added to your campaign. The ad becomes `active` and starts to run. Only an ad
      # with the `status` `pending_approval` can be approved.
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
      #   client.ads.approve(id: "id")
      #
      # @return [Whop_sdk::Types::Ad]
      def approve(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "ads/#{URI.encode_uri_component(params[:id].to_s)}/approve",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Ad.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Declines an ad that another user added to your campaign. The ad becomes `declined` and never runs. Only an ad
      # with the `status` `pending_approval` can be declined.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Ads::Types::DeclineAdsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.ads.decline(
      #     id: "id",
      #     note: "This promotes last year's cohort.",
      #     reason: "off_brand"
      #   )
      #
      # @return [Whop_sdk::Types::Ad]
      def decline(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Ads::Types::DeclineAdsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "ads/#{URI.encode_uri_component(params[:id].to_s)}/decline",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Ad.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Copies an ad into its own ad group or into another one. Copies keep the source ad's active or paused state.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Ads::Types::DuplicateAdsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.ads.duplicate(id: "id")
      #
      # @return [Whop_sdk::Ads::Types::DuplicateAdsResponse]
      def duplicate(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Ads::Types::DuplicateAdsRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "ads/#{URI.encode_uri_component(params[:id].to_s)}/duplicate",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Ads::Types::DuplicateAdsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Pauses an active ad. Also pauses its ad group when every other ad in the ad group is paused.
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
      #   client.ads.pause(id: "id")
      #
      # @return [Whop_sdk::Types::Ad]
      def pause(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "ads/#{URI.encode_uri_component(params[:id].to_s)}/pause",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Ad.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Resumes a paused ad. If its ad group is paused, resumes the ad group and pauses every other ad in it. If its ad
      # campaign is paused, resumes the campaign too.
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
      #   client.ads.unpause(id: "id")
      #
      # @return [Whop_sdk::Types::Ad]
      def unpause(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "ads/#{URI.encode_uri_component(params[:id].to_s)}/unpause",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Ad.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
