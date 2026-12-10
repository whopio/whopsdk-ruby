# frozen_string_literal: true

module Whop_sdk
  module Events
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

      # Lists identity-linked events, most recent first by default. Pass `identifier` for one person's journey, or omit
      # it to list an account's events within a time range. Events have the same shape as the `POST /events` intake:
      # attribution in `context`, identity in `user`.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :identifier
      # @option params [String, nil] :account_id
      # @option params [String, nil] :from
      # @option params [String, nil] :to
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [String, nil] :before
      # @option params [Whop_sdk::Events::Types::ListEventsRequestDirection, nil] :direction
      # @option params [String, nil] :event
      # @option params [String, nil] :source
      # @option params [Whop_sdk::Events::Types::ListEventsRequestAttributionModel, nil] :attribution_model
      # @option params [String, nil] :country
      # @option params [String, nil] :city
      # @option params [String, nil] :device
      # @option params [String, nil] :browser
      # @option params [String, nil] :os
      # @option params [String, nil] :utm_source
      # @option params [String, nil] :hostname
      # @option params [String, nil] :page
      #
      # @example
      #   client.events.list
      #
      # @return [Whop_sdk::Events::Types::ListEventsResponse]
      def list(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["identifier"] = params[:identifier] if params.key?(:identifier)
        query_params["account_id"] = params[:account_id] if params.key?(:account_id)
        query_params["from"] = params[:from] if params.key?(:from)
        query_params["to"] = params[:to] if params.key?(:to)
        query_params["first"] = params[:first] if params.key?(:first)
        query_params["after"] = params[:after] if params.key?(:after)
        query_params["before"] = params[:before] if params.key?(:before)
        query_params["direction"] = params[:direction] if params.key?(:direction)
        query_params["event"] = params[:event] if params.key?(:event)
        query_params["source"] = params[:source] if params.key?(:source)
        query_params["attribution_model"] = params[:attribution_model] if params.key?(:attribution_model)
        query_params["country"] = params[:country] if params.key?(:country)
        query_params["city"] = params[:city] if params.key?(:city)
        query_params["device"] = params[:device] if params.key?(:device)
        query_params["browser"] = params[:browser] if params.key?(:browser)
        query_params["os"] = params[:os] if params.key?(:os)
        query_params["utm_source"] = params[:utm_source] if params.key?(:utm_source)
        query_params["hostname"] = params[:hostname] if params.key?(:hostname)
        query_params["page"] = params[:page] if params.key?(:page)

        Whop_sdk::Internal::CursorItemIterator.new(
          cursor_field: :end_cursor,
          item_field: :data,
          initial_cursor: query_params["after"]
        ) do |next_cursor|
          query_params["after"] = next_cursor
          request = Whop_sdk::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
            method: "GET",
            path: "events",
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
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::Events::Types::ListEventsResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Records what an actor did, such as a page view, a lead or a purchase. Whop attributes it to the ads and links
      # that drove it. Send one event, or up to 100 events in `events`. Whop accepts all of them or none. A server sends
      # events with an API key. A browser sends them with no credential, as the Whop Pixel does. Whop sets the event
      # time, the IP address and the location.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Events::Types::CreateEventsRequestBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.events.create(
      #     account_id: "biz_xxxxxxxxxxxxxx",
      #     type: "view"
      #   )
      #
      # @return [Whop_sdk::Events::Types::CreateEventsResponse]
      def create(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "events",
          body: Whop_sdk::Events::Types::CreateEventsRequestBody.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Events::Types::CreateEventsResponse.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns a fully anonymized feed of recent money movement across Whop, most recent first, such as purchases, card
      # spend, and transfers between accounts. Each item carries only its `type`, a USD amount, a coarse location, and a
      # timestamp coarsened to the minute. The payload is identical for every caller and requires no authentication.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :event
      # @option params [Integer, nil] :first
      # @option params [String, nil] :after
      # @option params [String, nil] :before
      #
      # @example
      #   client.events.pulse
      #
      # @return [Whop_sdk::Events::Types::PulseEventsResponse]
      def pulse(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["event"] = params[:event] if params.key?(:event)
        query_params["first"] = params[:first] if params.key?(:first)
        query_params["after"] = params[:after] if params.key?(:after)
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
            path: "events/pulse",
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
            parsed_response = (response.body.to_s.empty? ? nil : Whop_sdk::Events::Types::PulseEventsResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end

      # Checks whether the Whop pixel is installed for an account, or on one page when you pass a `url`. Use it before
      # launching an ad to confirm its destination is tracked, or in a setup flow to tell a merchant whether their
      # install is live.
      #
      # @param request_options [Hash]
      # @param params [Whop_sdk::Events::Types::ValidatePixelEventsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.events.validate_pixel
      #
      # @return [Whop_sdk::Types::PixelValidation]
      def validate_pixel(request_options: {}, **params)
        params = Whop_sdk::Internal::Types::Utils.normalize_keys(params)
        request = Whop_sdk::Internal::JSON::Request.new(
          base_url: request_options[:base_url] || @base_url || @environment&.dig(:api),
          method: "POST",
          path: "events/validate_pixel",
          body: Whop_sdk::Events::Types::ValidatePixelEventsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Whop_sdk::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Whop_sdk::Types::PixelValidation.load(response.body))
        else
          error_class = Whop_sdk::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
