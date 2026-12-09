# frozen_string_literal: true

module Whop_sdk
  module Stats
    module TimeSeries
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

        # Retrieves a metric as a series of points over a time range for an account or user. For an aggregate that is
        # not bucketed over time, use a report from `GET /stats/reports`. The `market_prices` metric and `mode=public`
        # reads are public and require no authentication. Each metric takes its own scope: most need `stats:read`, the
        # earnings, markup revenue and `platform_markup_amount` metrics need `company:balance:read`,
        # `markup_earning_estimate` needs `company:update_child_fees`, `ad_delivery`, `ad_campaign_score`, `people` and
        # `events` also accept `ad_campaign:read`, and `cashback` and `cashback_qualified_spend` also accept
        # `payout:account:read`.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :metric
        # @option params [String, nil] :account_id
        # @option params [String, nil] :user_id
        # @option params [String] :from
        # @option params [String] :to
        # @option params [Whop_sdk::Stats::TimeSeries::Types::RetrieveTimeSeriesRequestInterval, nil] :interval
        # @option params [String, nil] :breakdown_by
        # @option params [String, nil] :convert_to
        # @option params [String, nil] :currency
        # @option params [String, nil] :time_zone
        # @option params [String, nil] :payment_method
        # @option params [String, nil] :card_network
        # @option params [String, nil] :dispute_reason
        # @option params [String, nil] :source
        # @option params [String, nil] :hostname
        # @option params [String, nil] :page
        # @option params [String, nil] :device_type
        # @option params [String, nil] :country_code
        # @option params [String, nil] :event_name
        # @option params [Whop_sdk::Stats::TimeSeries::Types::RetrieveTimeSeriesRequestEventType, nil] :event_type
        # @option params [String, nil] :custom_name
        # @option params [String, nil] :segment
        # @option params [String, nil] :category
        # @option params [String, nil] :merchant
        # @option params [String, nil] :fee_type
        # @option params [String, nil] :product
        # @option params [String, nil] :status
        # @option params [String, nil] :access_level
        # @option params [String, nil] :most_recent_action
        # @option params [String, nil] :referred_user_id
        # @option params [String, nil] :ad_campaign_ids
        # @option params [String, nil] :ad_group_ids
        # @option params [String, nil] :ad_ids
        # @option params [Whop_sdk::Stats::TimeSeries::Types::RetrieveTimeSeriesRequestSnapshotWindow, nil] :snapshot_window
        # @option params [String, nil] :event
        # @option params [String, nil] :business_type
        # @option params [String, nil] :industry_type
        # @option params [String, nil] :product_category
        # @option params [String, nil] :account_country
        # @option params [String, nil] :issuer
        # @option params [String, nil] :webhook_id
        # @option params [String, nil] :conversion_window
        # @option params [Boolean, nil] :mature_only
        # @option params [Whop_sdk::Types::RetrieveTimeSeriesRequestSteps, nil] :steps
        # @option params [String, nil] :compare_to
        # @option params [Integer, nil] :confidence_level
        # @option params [Boolean, nil] :contactable
        # @option params [Boolean, nil] :has_purchased
        # @option params [String, nil] :first_seen_after
        # @option params [String, nil] :first_seen_before
        # @option params [String, nil] :last_seen_after
        # @option params [String, nil] :last_seen_before
        # @option params [Integer, nil] :first_seen_within_days
        # @option params [Integer, nil] :last_seen_within_days
        # @option params [Boolean, nil] :known
        # @option params [Boolean, nil] :has_email
        # @option params [Boolean, nil] :has_phone
        # @option params [Integer, nil] :ltv_gt
        # @option params [Integer, nil] :ltv_gte
        # @option params [Integer, nil] :ltv_lt
        # @option params [Integer, nil] :ltv_lte
        # @option params [Integer, nil] :aov_gt
        # @option params [Integer, nil] :aov_gte
        # @option params [Integer, nil] :aov_lt
        # @option params [Integer, nil] :aov_lte
        # @option params [Integer, nil] :purchase_count_gt
        # @option params [Integer, nil] :purchase_count_gte
        # @option params [Integer, nil] :purchase_count_lt
        # @option params [Integer, nil] :purchase_count_lte
        # @option params [Integer, nil] :event_count_gt
        # @option params [Integer, nil] :event_count_gte
        # @option params [Integer, nil] :event_count_lt
        # @option params [Integer, nil] :event_count_lte
        # @option params [String, nil] :referring_account_id
        # @option params [String, nil] :team_lead_id
        # @option params [Whop_sdk::Stats::TimeSeries::Types::RetrieveTimeSeriesRequestActivity, nil] :activity
        # @option params [String, nil] :earning_partner_id
        # @option params [String, nil] :first_sale_after
        # @option params [String, nil] :first_sale_before
        # @option params [String, nil] :income_source
        # @option params [Integer, nil] :breakdown_limit
        # @option params [Whop_sdk::Stats::TimeSeries::Types::RetrieveTimeSeriesRequestMode, nil] :mode
        # @option params [String, nil] :account_ids
        # @option params [String, nil] :runner_ids
        #
        # @example
        #   client.stats.time_series.retrieve(
        #     metric: "metric",
        #     from: "from",
        #     to: "to",
        #     ad_campaign_ids: ["adcamp_xxxxxxxxxxxxxx"],
        #     ad_group_ids: ["adgrp_xxxxxxxxxxxxxx"],
        #     ad_ids: ["ad_xxxxxxxxxxxxxx"],
        #     account_ids: ["biz_xxxxxxxxxxxxxx"],
        #     runner_ids: ["user_xxxxxxxxxxxxxx"]
        #   )
        #
        # @return [Whop_sdk::Stats::TimeSeries::Types::RetrieveTimeSeriesResponse]
        def retrieve(request_options: {}, **params)
          params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params["account_id"] = params[:account_id] if params.key?(:account_id)
          query_params["user_id"] = params[:user_id] if params.key?(:user_id)
          query_params["from"] = params[:from] if params.key?(:from)
          query_params["to"] = params[:to] if params.key?(:to)
          query_params["interval"] = params[:interval] if params.key?(:interval)
          query_params["breakdown_by"] = params[:breakdown_by] if params.key?(:breakdown_by)
          query_params["convert_to"] = params[:convert_to] if params.key?(:convert_to)
          query_params["currency"] = params[:currency] if params.key?(:currency)
          query_params["time_zone"] = params[:time_zone] if params.key?(:time_zone)
          query_params["payment_method"] = params[:payment_method] if params.key?(:payment_method)
          query_params["card_network"] = params[:card_network] if params.key?(:card_network)
          query_params["dispute_reason"] = params[:dispute_reason] if params.key?(:dispute_reason)
          query_params["source"] = params[:source] if params.key?(:source)
          query_params["hostname"] = params[:hostname] if params.key?(:hostname)
          query_params["page"] = params[:page] if params.key?(:page)
          query_params["device_type"] = params[:device_type] if params.key?(:device_type)
          query_params["country_code"] = params[:country_code] if params.key?(:country_code)
          query_params["event_name"] = params[:event_name] if params.key?(:event_name)
          query_params["event_type"] = params[:event_type] if params.key?(:event_type)
          query_params["custom_name"] = params[:custom_name] if params.key?(:custom_name)
          query_params["segment"] = params[:segment] if params.key?(:segment)
          query_params["category"] = params[:category] if params.key?(:category)
          query_params["merchant"] = params[:merchant] if params.key?(:merchant)
          query_params["fee_type"] = params[:fee_type] if params.key?(:fee_type)
          query_params["product"] = params[:product] if params.key?(:product)
          query_params["status"] = params[:status] if params.key?(:status)
          query_params["access_level"] = params[:access_level] if params.key?(:access_level)
          query_params["most_recent_action"] = params[:most_recent_action] if params.key?(:most_recent_action)
          query_params["referred_user_id"] = params[:referred_user_id] if params.key?(:referred_user_id)
          query_params["ad_campaign_ids"] = params[:ad_campaign_ids] if params.key?(:ad_campaign_ids)
          query_params["ad_group_ids"] = params[:ad_group_ids] if params.key?(:ad_group_ids)
          query_params["ad_ids"] = params[:ad_ids] if params.key?(:ad_ids)
          query_params["snapshot_window"] = params[:snapshot_window] if params.key?(:snapshot_window)
          query_params["event"] = params[:event] if params.key?(:event)
          query_params["business_type"] = params[:business_type] if params.key?(:business_type)
          query_params["industry_type"] = params[:industry_type] if params.key?(:industry_type)
          query_params["product_category"] = params[:product_category] if params.key?(:product_category)
          query_params["account_country"] = params[:account_country] if params.key?(:account_country)
          query_params["issuer"] = params[:issuer] if params.key?(:issuer)
          query_params["webhook_id"] = params[:webhook_id] if params.key?(:webhook_id)
          query_params["conversion_window"] = params[:conversion_window] if params.key?(:conversion_window)
          query_params["mature_only"] = params[:mature_only] if params.key?(:mature_only)
          query_params["steps"] = params[:steps] if params.key?(:steps)
          query_params["compare_to"] = params[:compare_to] if params.key?(:compare_to)
          query_params["confidence_level"] = params[:confidence_level] if params.key?(:confidence_level)
          query_params["contactable"] = params[:contactable] if params.key?(:contactable)
          query_params["has_purchased"] = params[:has_purchased] if params.key?(:has_purchased)
          query_params["first_seen_after"] = params[:first_seen_after] if params.key?(:first_seen_after)
          query_params["first_seen_before"] = params[:first_seen_before] if params.key?(:first_seen_before)
          query_params["last_seen_after"] = params[:last_seen_after] if params.key?(:last_seen_after)
          query_params["last_seen_before"] = params[:last_seen_before] if params.key?(:last_seen_before)
          query_params["first_seen_within_days"] = params[:first_seen_within_days] if params.key?(:first_seen_within_days)
          query_params["last_seen_within_days"] = params[:last_seen_within_days] if params.key?(:last_seen_within_days)
          query_params["known"] = params[:known] if params.key?(:known)
          query_params["has_email"] = params[:has_email] if params.key?(:has_email)
          query_params["has_phone"] = params[:has_phone] if params.key?(:has_phone)
          query_params["ltv_gt"] = params[:ltv_gt] if params.key?(:ltv_gt)
          query_params["ltv_gte"] = params[:ltv_gte] if params.key?(:ltv_gte)
          query_params["ltv_lt"] = params[:ltv_lt] if params.key?(:ltv_lt)
          query_params["ltv_lte"] = params[:ltv_lte] if params.key?(:ltv_lte)
          query_params["aov_gt"] = params[:aov_gt] if params.key?(:aov_gt)
          query_params["aov_gte"] = params[:aov_gte] if params.key?(:aov_gte)
          query_params["aov_lt"] = params[:aov_lt] if params.key?(:aov_lt)
          query_params["aov_lte"] = params[:aov_lte] if params.key?(:aov_lte)
          query_params["purchase_count_gt"] = params[:purchase_count_gt] if params.key?(:purchase_count_gt)
          query_params["purchase_count_gte"] = params[:purchase_count_gte] if params.key?(:purchase_count_gte)
          query_params["purchase_count_lt"] = params[:purchase_count_lt] if params.key?(:purchase_count_lt)
          query_params["purchase_count_lte"] = params[:purchase_count_lte] if params.key?(:purchase_count_lte)
          query_params["event_count_gt"] = params[:event_count_gt] if params.key?(:event_count_gt)
          query_params["event_count_gte"] = params[:event_count_gte] if params.key?(:event_count_gte)
          query_params["event_count_lt"] = params[:event_count_lt] if params.key?(:event_count_lt)
          query_params["event_count_lte"] = params[:event_count_lte] if params.key?(:event_count_lte)
          query_params["referring_account_id"] = params[:referring_account_id] if params.key?(:referring_account_id)
          query_params["team_lead_id"] = params[:team_lead_id] if params.key?(:team_lead_id)
          query_params["activity"] = params[:activity] if params.key?(:activity)
          query_params["earning_partner_id"] = params[:earning_partner_id] if params.key?(:earning_partner_id)
          query_params["first_sale_after"] = params[:first_sale_after] if params.key?(:first_sale_after)
          query_params["first_sale_before"] = params[:first_sale_before] if params.key?(:first_sale_before)
          query_params["income_source"] = params[:income_source] if params.key?(:income_source)
          query_params["breakdown_limit"] = params[:breakdown_limit] if params.key?(:breakdown_limit)
          query_params["mode"] = params[:mode] if params.key?(:mode)
          query_params["account_ids"] = params[:account_ids] if params.key?(:account_ids)
          query_params["runner_ids"] = params[:runner_ids] if params.key?(:runner_ids)

          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "GET",
            path: "stats/time_series/#{URI.encode_uri_component(params[:metric].to_s)}",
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
            (response.body.to_s.empty? ? nil : Whop_sdk::Stats::TimeSeries::Types::RetrieveTimeSeriesResponse.load(response.body))
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # Builds a time series of the metric in the path and any `additional_metrics`. Each period has one row for each
        # interval. With `breakdown_by`, each period has one row for each interval and value of the property. To get one
        # value for each metric over the period, use `GET /stats/{metric}/reports`.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :metric
        # @option params [String, nil] :additional_metrics
        # @option params [Whop_sdk::Stats::TimeSeries::Types::BuildTimeSeriesRequestMode, nil] :mode
        # @option params [String, nil] :account_id
        # @option params [String, nil] :account_ids
        # @option params [String, nil] :user_id
        # @option params [String, nil] :period
        # @option params [String, nil] :from
        # @option params [String, nil] :to
        # @option params [Whop_sdk::Stats::TimeSeries::Types::BuildTimeSeriesRequestCompareTo, nil] :compare_to
        # @option params [String, nil] :breakdown_by
        # @option params [Integer, nil] :breakdown_limit
        # @option params [String, nil] :window
        # @option params [Whop_sdk::Stats::TimeSeries::Types::BuildTimeSeriesRequestInterval] :interval
        #
        # @example
        #   client.stats.time_series.build(
        #     metric: "metric",
        #     interval: "hour"
        #   )
        #
        # @return [Whop_sdk::Stats::TimeSeries::Types::BuildTimeSeriesResponse]
        def build(request_options: {}, **params)
          params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params["additional_metrics"] = params[:additional_metrics] if params.key?(:additional_metrics)
          query_params["mode"] = params[:mode] if params.key?(:mode)
          query_params["account_id"] = params[:account_id] if params.key?(:account_id)
          query_params["account_ids"] = params[:account_ids] if params.key?(:account_ids)
          query_params["user_id"] = params[:user_id] if params.key?(:user_id)
          query_params["period"] = params[:period] if params.key?(:period)
          query_params["from"] = params[:from] if params.key?(:from)
          query_params["to"] = params[:to] if params.key?(:to)
          query_params["compare_to"] = params[:compare_to] if params.key?(:compare_to)
          query_params["breakdown_by"] = params[:breakdown_by] if params.key?(:breakdown_by)
          query_params["breakdown_limit"] = params[:breakdown_limit] if params.key?(:breakdown_limit)
          query_params["window"] = params[:window] if params.key?(:window)
          query_params["interval"] = params[:interval] if params.key?(:interval)

          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "GET",
            path: "stats/#{URI.encode_uri_component(params[:metric].to_s)}/time_series",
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
            (response.body.to_s.empty? ? nil : Whop_sdk::Stats::TimeSeries::Types::BuildTimeSeriesResponse.load(response.body))
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end
    end
  end
end
