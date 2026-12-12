# frozen_string_literal: true

module Whop_sdk
  module ExternalAccounts
    module Resources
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

        # Lists what a connected account can link to a customer with `external_resources` on `PATCH /members/{id}`. For
        # Slack, the `chat` resources are the channels the teammate who connected it is in. Only that teammate can list
        # them.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :id
        # @option params [String] :account_id
        # @option params [Whop_sdk::ExternalAccounts::Resources::Types::ListResourcesRequestType, nil] :type
        # @option params [Integer, nil] :first
        # @option params [String, nil] :after
        #
        # @example
        #   client.external_accounts.resources.list(
        #     id: "id",
        #     account_id: "account_id"
        #   )
        #
        # @return [Whop_sdk::ExternalAccounts::Resources::Types::ListResourcesResponse]
        def list(request_options: {}, **params)
          params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params["account_id"] = params[:account_id] if params.key?(:account_id)
          query_params["type"] = params[:type] if params.key?(:type)
          query_params["first"] = params[:first] if params.key?(:first)
          query_params["after"] = params[:after] if params.key?(:after)

          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "GET",
            path: "external_accounts/#{URI.encode_uri_component(params[:id].to_s)}/resources",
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
            (response.body.to_s.empty? ? nil : Whop_sdk::ExternalAccounts::Resources::Types::ListResourcesResponse.load(response.body))
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end
    end
  end
end
