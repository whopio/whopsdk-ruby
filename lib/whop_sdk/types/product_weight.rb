# frozen_string_literal: true

module Whop_sdk
  module Types
    class ProductWeight < Internal::Types::Model
      field :unit, -> { Whop_sdk::Types::ProductWeightUnit }, optional: false, nullable: false

      field :value, -> { Integer }, optional: false, nullable: false
    end
  end
end
