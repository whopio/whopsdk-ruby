# frozen_string_literal: true

module Whop_sdk
  module Types
    class ShipmentLabel < Internal::Types::Model
      field :amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :carrier, -> { String }, optional: false, nullable: true

      field :checkout_configuration_id, -> { String }, optional: false, nullable: true

      field :label_format, -> { Whop_sdk::Types::ShipmentLabelLabelFormat }, optional: false, nullable: true

      field :label_url, -> { String }, optional: false, nullable: true

      field :payment_id, -> { String }, optional: false, nullable: true

      field :purchased_at, -> { String }, optional: false, nullable: true

      field :seller_account_id, -> { String }, optional: false, nullable: true

      field :service, -> { String }, optional: false, nullable: true

      field :ship_from, -> { Whop_sdk::Types::ShipmentLabelAddress }, optional: false, nullable: true

      field :source, -> { Whop_sdk::Types::ShipmentLabelSource }, optional: false, nullable: false

      field :status, -> { Whop_sdk::Types::ShipmentLabelStatus }, optional: false, nullable: false

      field :tracking_number, -> { String }, optional: false, nullable: true

      field :tracking_url, -> { String }, optional: false, nullable: true

      field :variant_id, -> { String }, optional: false, nullable: true
    end
  end
end
