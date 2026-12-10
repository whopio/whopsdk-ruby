# frozen_string_literal: true

module Whop_sdk
  module Events
    module Types
      class CreateEventsResponseEvents < Internal::Types::Model
        field :events, -> { Internal::Types::Array[Whop_sdk::Events::Types::CreateEventsResponseEventsEventsItem] }, optional: false, nullable: false
      end
    end
  end
end
