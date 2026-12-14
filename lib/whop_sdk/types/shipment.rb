# frozen_string_literal: true

module Whop_sdk
  module Types
    class Shipment < Internal::Types::Model
      field :account_id, -> { String }, optional: false, nullable: false

      field :checkpoints, -> { Internal::Types::Array[Whop_sdk::Types::ShipmentCheckpoint] }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false

      field :id, -> { String }, optional: false, nullable: false

      field :label, -> { Whop_sdk::Types::ShipmentLabel }, optional: false, nullable: true

      field :line_items, -> { Internal::Types::Array[Whop_sdk::Types::ShipmentLineItem] }, optional: false, nullable: false

      field :membership_id, -> { String }, optional: false, nullable: true

      field :parcel, -> { Whop_sdk::Types::ShipmentLabelParcel }, optional: false, nullable: true

      field :payment_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :product, -> { Whop_sdk::Types::ShipmentProduct }, optional: false, nullable: true

      field :status, -> { Whop_sdk::Types::ShipmentStatus }, optional: false, nullable: false

      field :updated_at, -> { String }, optional: false, nullable: false
    end
  end
end
