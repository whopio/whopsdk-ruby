# frozen_string_literal: true

module Whop_sdk
  module Shipments
    module Types
      class CreateShipmentsRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: true, nullable: false

        field :label, -> { Whop_sdk::Shipments::Types::CreateShipmentsRequestLabel }, optional: false, nullable: false

        field :line_items, -> { Internal::Types::Array[Whop_sdk::Shipments::Types::CreateShipmentsRequestLineItemsItem] }, optional: false, nullable: false
      end
    end
  end
end
