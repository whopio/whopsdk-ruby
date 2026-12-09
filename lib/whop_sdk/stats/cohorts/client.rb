# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Cohorts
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

        # Builds cohorts of the metric in the path and any `additional_metrics`. A cohort is the owners whose anchor
        # falls in the same interval. Each point is the value of the cohort at one age. An age is a whole interval since
        # the start of the cohort. List the anchors and intervals of each metric with `GET /stats`.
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
        # @option params [Whop_sdk::Stats::Cohorts::Types::BuildCohortsRequestMode, nil] :mode
        # @option params [String, nil] :account_id
        # @option params [String, nil] :user_id
        # @option params [String, nil] :period
        # @option params [String, nil] :from
        # @option params [String, nil] :to
        # @option params [String] :anchor
        # @option params [Whop_sdk::Stats::Cohorts::Types::BuildCohortsRequestInterval] :interval
        # @option params [String, nil] :ages
        #
        # @example
        #   client.stats.cohorts.build(
        #     metric: "metric",
        #     anchor: "first_network_volume_usd",
        #     interval: "day",
        #     ages: "0,1,2,3,6"
        #   )
        #
        # @return [Whop_sdk::Stats::Cohorts::Types::BuildCohortsResponse]
        def build(request_options: {}, **params)
          params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params["additional_metrics"] = params[:additional_metrics] if params.key?(:additional_metrics)
          query_params["mode"] = params[:mode] if params.key?(:mode)
          query_params["account_id"] = params[:account_id] if params.key?(:account_id)
          query_params["user_id"] = params[:user_id] if params.key?(:user_id)
          query_params["period"] = params[:period] if params.key?(:period)
          query_params["from"] = params[:from] if params.key?(:from)
          query_params["to"] = params[:to] if params.key?(:to)
          query_params["anchor"] = params[:anchor] if params.key?(:anchor)
          query_params["interval"] = params[:interval] if params.key?(:interval)
          query_params["ages"] = params[:ages] if params.key?(:ages)

          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "GET",
            path: "stats/#{URI.encode_uri_component(params[:metric].to_s)}/cohorts",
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
            (response.body.to_s.empty? ? nil : Whop_sdk::Stats::Cohorts::Types::BuildCohortsResponse.load(response.body))
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end
    end
  end
end
