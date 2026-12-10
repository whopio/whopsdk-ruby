# frozen_string_literal: true

module Whop_sdk
  module Types
    # What the line is worth for all its units, in the kind and the unit of the event's `value`.
    class EventInputItemsItemValue < Internal::Types::Model
      field :amount, -> { Integer }, optional: false, nullable: false

      field :kind, -> { Whop_sdk::Types::EventInputItemsItemValueKind }, optional: false, nullable: false

      field :unit, -> { String }, optional: false, nullable: false
    end
  end
end
