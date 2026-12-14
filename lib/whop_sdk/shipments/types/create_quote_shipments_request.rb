# frozen_string_literal: true

module Whop_sdk
  module Shipments
    module Types
      class CreateQuoteShipmentsRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: true, nullable: false

        field :line_items, -> { Internal::Types::Array[Whop_sdk::Shipments::Types::CreateQuoteShipmentsRequestLineItemsItem] }, optional: true, nullable: false

        field :parcel, -> { Whop_sdk::Shipments::Types::CreateQuoteShipmentsRequestParcel }, optional: false, nullable: false

        field :ship_from, -> { Whop_sdk::Shipments::Types::CreateQuoteShipmentsRequestShipFrom }, optional: false, nullable: false

        field :shipment_id, -> { String }, optional: true, nullable: false
      end
    end
  end
end
