# frozen_string_literal: true

module Whop_sdk
  module Products
    module Types
      # Dimensions of one item, excluding packaging. Replaces all dimensions. Send `null` to clear them.
      class CreateProductsRequestDimensions < Internal::Types::Model
        field :height, -> { Integer }, optional: false, nullable: false

        field :length, -> { Integer }, optional: false, nullable: false

        field :unit, -> { Whop_sdk::Products::Types::CreateProductsRequestDimensionsUnit }, optional: false, nullable: false

        field :width, -> { Integer }, optional: false, nullable: false
      end
    end
  end
end
