# frozen_string_literal: true

module Whop_sdk
  module Experiments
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

      # Lists the experiments and feature flags owned by an account. Requires `experiment:read` on the account.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :account_id
      # @option params [Whop_sdk::Types::ExperimentResourceReference, nil] :related_resource
      # @option params [Whop_sdk::Experiments::Types::ListExperimentsRequestStatus, nil] :status
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [Integer, nil] :last
      # @option params [String, nil] :before
      # @option params [Whop_sdk::Experiments::Types::ListExperimentsRequestOrder, nil] :order
      # @option params [Whop_sdk::Experiments::Types::ListExperimentsRequestDirection, nil] :direction
      #
      # @example
      #   client.experiments.list
      #
      # @return [Whop_sdk::Experiments::Types::ListExperimentsResponse]
      def list(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["related_resource"] = params[:related_resource] if params.key?(:related_resource)
        query_params["status"] = params[:status] if params.key?(:status)
        query_params["first"] = params[:first] if params.key?(:first)
        query_params["after"] = params[:after] if params.key?(:after)
        query_params["last"] = params[:last] if params.key?(:last)
        query_params["before"] = params[:before] if params.key?(:before)
        query_params["order"] = params[:order] if params.key?(:order)
        query_params["direction"] = params[:direction] if params.key?(:direction)

        Whop_sdk::Internal::CursorItemIterator.new(
          cursor_field: :end_cursor,
          item_field: :data,
          initial_cursor: query_params["after"]
        ) do |next_cursor|
          query_params["after"] = next_cursor
          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "GET",
            path: "experiments",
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
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::Experiments::Types::ListExperimentsResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Creates an experiment or feature flag in `draft` status for an account. Nothing is served until you activate it
      # with `POST /experiments/:id/activate`, which needs Economic Intelligence on for the account. Requires
      # `experiment:manage` on the account.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Experiments::Types::CreateExperimentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.experiments.create(
      #     account_id: "biz_xxxxxxxxxxxxxx",
      #     flag_key: "checkout_redesign_v2"
      #   )
      #
      # @return [Whop_sdk::Types::Experiment]
      def create(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "experiments",
          body: Whop_sdk::Experiments::Types::CreateExperimentsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Experiment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Evaluates experiments and feature flags for a subject and records an exposure. Pass `flag_key` to evaluate one
      # flag, or `flag_keys` to evaluate several flags in one request. Omit both to evaluate every active flag in the
      # account and related resource scope. Requires no authentication. When a credential resolves, the exposure event
      # records its authentication method, API key ID, and signed-in user ID.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Whop_sdk::Types::ExposuresExperimentsRequestSubject, nil] :subject
      # @option params [Whop_sdk::Types::ExperimentResourceReference, nil] :related_resource
      # @option params [String, nil] :flag_key
      # @option params [String, nil] :flag_keys
      # @option params [String, nil] :account_id
      # @option params [String, nil] :properties
      # @option params [Boolean, nil] :log_exposure
      #
      # @example
      #   client.experiments.exposures
      #
      # @return [Whop_sdk::Experiments::Types::ExposuresExperimentsResponse]
      def exposures(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["subject"] = params[:subject] if params.key?(:subject)
        query_params["related_resource"] = params[:related_resource] if params.key?(:related_resource)
        query_params["flag_key"] = params[:flag_key] if params.key?(:flag_key)
        query_params["flag_keys"] = params[:flag_keys] if params.key?(:flag_keys)
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["properties"] = params[:properties] if params.key?(:properties)
        query_params["log_exposure"] = params[:log_exposure] if params.key?(:log_exposure)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "experiments/exposures",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Experiments::Types::ExposuresExperimentsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieves an experiment or feature flag by its `expt_` ID or `flag_key` handle. Requires `experiment:read` on
      # the owning account.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String, nil] :account_id
      #
      # @example
      #   client.experiments.retrieve(id: "id")
      #
      # @return [Whop_sdk::Types::Experiment]
      def retrieve(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "experiments/#{URI.encode_uri_component(params[:id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Experiment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Updates the targeting rules, treatment allocation, or hypothesis of an existing experiment or feature flag. To
      # change its lifecycle, use the `activate`, `pause`, and `end` endpoints instead. Requires `experiment:manage` on
      # the owning account.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Experiments::Types::UpdateExperimentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String, nil] :account_id
      #
      # @example
      #   client.experiments.update(id: "id")
      #
      # @return [Whop_sdk::Types::Experiment]
      def update(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Experiments::Types::UpdateExperimentsRequest.new(params).to_h
        non_body_param_names = %w[id account_id]
        body = request_data.except(*non_body_param_names)

        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "PATCH",
          path: "experiments/#{URI.encode_uri_component(params[:id].to_s)}",
          query: query_params,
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Experiment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Starts or resumes an experiment or feature flag so evaluation begins serving it. Activating a draft sets
      # `started_at`. Activating a paused experiment keeps the original start. Only drafts and paused experiments can be
      # activated. Requires `experiment:manage` on the owning account. Activating needs Economic Intelligence on for the
      # owning account. When it is off, the request returns `403` and the experiment keeps its status. Turn it on with
      # `PATCH /accounts/:account_id/preferences`. Creating, editing, pausing, and ending an experiment without a winner
      # do not need it.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Experiments::Types::ActivateExperimentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String, nil] :account_id
      #
      # @example
      #   client.experiments.activate(id: "id")
      #
      # @return [Whop_sdk::Types::Experiment]
      def activate(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Experiments::Types::ActivateExperimentsRequest.new(params).to_h
        non_body_param_names = %w[id account_id]
        body = request_data.except(*non_body_param_names)

        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "experiments/#{URI.encode_uri_component(params[:id].to_s)}/activate",
          query: query_params,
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Experiment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Concludes the experiment and records required `findings`. Pass `winning_arm` to serve the winning treatment to
      # everyone. A treatment on an automation is published as its live version. Omit it when control won. Ended
      # experiments cannot restart, but may be ended again to correct the winner. Requires `experiment:manage` on the
      # owning account. Passing `winning_arm` needs Economic Intelligence on for the owning account, like activating.
      # Ending without one does not.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Experiments::Types::EndExperimentsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String, nil] :account_id
      #
      # @example
      #   client.experiments.end_(
      #     id: "id",
      #     findings: "Treatment lifted signups 12%, shipping it to everyone."
      #   )
      #
      # @return [Whop_sdk::Types::Experiment]
      def end_(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request_data = Whop_sdk::Experiments::Types::EndExperimentsRequest.new(params).to_h
        non_body_param_names = %w[id account_id]
        body = request_data.except(*non_body_param_names)

        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "experiments/#{URI.encode_uri_component(params[:id].to_s)}/end",
          query: query_params,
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Experiment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Pauses an active experiment or feature flag: evaluation stops serving it and exposures stop flowing. Assignments
      # are keyed on stable identity, so users return to their original arm when the experiment resumes. Requires
      # `experiment:manage` on the owning account.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String, nil] :account_id
      #
      # @example
      #   client.experiments.pause(id: "id")
      #
      # @return [Whop_sdk::Types::Experiment]
      def pause(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "experiments/#{URI.encode_uri_component(params[:id].to_s)}/pause",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::Experiment.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns an experiment's results: one reading per target stat, with the arms it was read on. Requires
      # `experiment:read` on the owning account, and the read scope of each target stat's metric, `stats:read` for most.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String, nil] :account_id
      # @option params [String, nil] :from
      # @option params [String, nil] :to
      #
      # @example
      #   client.experiments.results(id: "id")
      #
      # @return [Whop_sdk::Experiments::Types::ResultsExperimentsResponse]
      def results(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["from"] = params[:from] if params.key?(:from)
        query_params["to"] = params[:to] if params.key?(:to)

        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "GET",
          path: "experiments/#{URI.encode_uri_component(params[:id].to_s)}/results",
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
          (response.body.to_s.empty? ? nil : Whop_sdk::Experiments::Types::ResultsExperimentsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
