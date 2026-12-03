# frozen_string_literal: true

module Whop_sdk
  module Products
    module Types
      # Weight of one item, excluding packaging. Replaces the whole weight. Send `null` to clear it.
      class UpdateProductsRequestWeight < Internal::Types::Model
        field :unit, -> { Whop_sdk::Products::Types::UpdateProductsRequestWeightUnit }, optional: false, nullable: false

        field :value, -> { Integer }, optional: false, nullable: false
      end
    end
  end
end
