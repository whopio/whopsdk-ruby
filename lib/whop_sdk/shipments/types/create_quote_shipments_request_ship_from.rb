# frozen_string_literal: true

module Whop_sdk
  module Shipments
    module Types
      class CreateQuoteShipmentsRequestShipFrom < Internal::Types::Model
        field :city, -> { String }, optional: false, nullable: false

        field :country, -> { Whop_sdk::Shipments::Types::CreateQuoteShipmentsRequestShipFromCountry }, optional: false, nullable: false

        field :line1, -> { String }, optional: false, nullable: false

        field :line2, -> { String }, optional: true, nullable: false

        field :name, -> { String }, optional: false, nullable: false

        field :phone, -> { String }, optional: true, nullable: false

        field :postal_code, -> { String }, optional: false, nullable: false

        field :state, -> { String }, optional: false, nullable: false
      end
    end
  end
end
