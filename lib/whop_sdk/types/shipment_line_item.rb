# frozen_string_literal: true

module Whop_sdk
  module Types
    class ShipmentLineItem < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :label, -> { String }, optional: false, nullable: true

      field :product_id, -> { String }, optional: false, nullable: true

      field :product_title, -> { String }, optional: false, nullable: true

      field :quantity, -> { Integer }, optional: false, nullable: false

      field :variant_id, -> { String }, optional: false, nullable: true

      field :variant_title, -> { String }, optional: false, nullable: true
    end
  end
end
