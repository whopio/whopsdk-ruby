# frozen_string_literal: true

module Whop_sdk
  module Types
    # What the event is worth, such as the price of a purchase. An event has one value.
    class EventInputValue < Internal::Types::Model
      field :amount, -> { Integer }, optional: false, nullable: false

      field :kind, -> { Whop_sdk::Types::EventInputValueKind }, optional: false, nullable: false

      field :unit, -> { String }, optional: false, nullable: false
    end
  end
end
