# frozen_string_literal: true

module Whop_sdk
  module Types
    # The client's connection, as the client rates it. Whop sets the IP address and the location from the request.
    class EventInputNetwork < Internal::Types::Model
      field :downlink_mbps, -> { Integer }, optional: true, nullable: false

      field :effective_type, -> { Whop_sdk::Types::EventInputNetworkEffectiveType }, optional: true, nullable: false

      field :rtt_ms, -> { Integer }, optional: true, nullable: false
    end
  end
end
