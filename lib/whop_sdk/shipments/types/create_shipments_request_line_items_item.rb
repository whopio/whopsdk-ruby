# frozen_string_literal: true

module Whop_sdk
  module Shipments
    module Types
      class CreateShipmentsRequestLineItemsItem < Internal::Types::Model
        field :line_item_id, -> { String }, optional: false, nullable: false

        field :quantity, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
