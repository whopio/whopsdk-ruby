# frozen_string_literal: true

module Whop_sdk
  module Types
    class ProductDimensions < Internal::Types::Model
      field :height, -> { Integer }, optional: false, nullable: false

      field :length, -> { Integer }, optional: false, nullable: false

      field :unit, -> { Whop_sdk::Types::ProductDimensionsUnit }, optional: false, nullable: false

      field :width, -> { Integer }, optional: false, nullable: false
    end
  end
end
