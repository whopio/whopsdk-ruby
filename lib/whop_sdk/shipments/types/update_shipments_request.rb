# frozen_string_literal: true

module Whop_sdk
  module Shipments
    module Types
      class UpdateShipmentsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :label, -> { Whop_sdk::Shipments::Types::UpdateShipmentsRequestLabel }, optional: true, nullable: false

        field :line_items, -> { Internal::Types::Array[Whop_sdk::Shipments::Types::UpdateShipmentsRequestLineItemsItem] }, optional: true, nullable: false
      end
    end
  end
end
