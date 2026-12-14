# frozen_string_literal: true

module Whop_sdk
  module Types
    class ShipmentLabelAddress < Internal::Types::Model
      field :city, -> { String }, optional: false, nullable: false

      field :country, -> { Whop_sdk::Types::ShipmentLabelAddressCountry }, optional: false, nullable: false

      field :line1, -> { String }, optional: false, nullable: false

      field :line2, -> { String }, optional: false, nullable: true

      field :name, -> { String }, optional: false, nullable: false

      field :phone, -> { String }, optional: false, nullable: true

      field :postal_code, -> { String }, optional: false, nullable: false

      field :state, -> { String }, optional: false, nullable: false
    end
  end
end
