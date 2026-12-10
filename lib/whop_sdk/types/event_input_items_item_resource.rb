# frozen_string_literal: true

module Whop_sdk
  module Types
    # The thing in the line, such as a variant.
    class EventInputItemsItemResource < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :resource_type, -> { String }, optional: false, nullable: false
    end
  end
end
