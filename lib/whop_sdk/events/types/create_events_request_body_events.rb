# frozen_string_literal: true

module Whop_sdk
  module Events
    module Types
      class CreateEventsRequestBodyEvents < Internal::Types::Model
        field :events, -> { Internal::Types::Array[Whop_sdk::Types::EventInput] }, optional: false, nullable: false
      end
    end
  end
end
