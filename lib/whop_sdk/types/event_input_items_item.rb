# frozen_string_literal: true

module Whop_sdk
  module Types
    class EventInputItemsItem < Internal::Types::Model
      field :quantity, -> { Integer }, optional: true, nullable: false

      field :resource, -> { Whop_sdk::Types::EventInputItemsItemResource }, optional: false, nullable: false

      field :title, -> { String }, optional: true, nullable: false

      field :value, -> { Whop_sdk::Types::EventInputItemsItemValue }, optional: true, nullable: false
    end
  end
end
