# frozen_string_literal: true

module Whop_sdk
  module Types
    class ReceiptLineItem < Internal::Types::Model
      field :discount_amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :id, -> { String }, optional: false, nullable: true

      field :label, -> { String }, optional: false, nullable: true

      field :product_id, -> { String }, optional: false, nullable: true

      field :product_title, -> { String }, optional: false, nullable: true

      field :quantity, -> { Integer }, optional: false, nullable: false

      field :refunded_quantity, -> { Integer }, optional: false, nullable: false

      field :shippable_quantity, -> { Integer }, optional: false, nullable: false

      field :shipped_quantity, -> { Integer }, optional: false, nullable: false

      field :sku, -> { String }, optional: false, nullable: true

      field :subtotal, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :variant_id, -> { String }, optional: false, nullable: true

      field :variant_title, -> { String }, optional: false, nullable: true
    end
  end
end
