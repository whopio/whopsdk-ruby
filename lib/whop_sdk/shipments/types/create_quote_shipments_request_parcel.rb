# frozen_string_literal: true

module Whop_sdk
  module Shipments
    module Types
      class CreateQuoteShipmentsRequestParcel < Internal::Types::Model
        field :dimension_unit, -> { Whop_sdk::Shipments::Types::CreateQuoteShipmentsRequestParcelDimensionUnit }, optional: false, nullable: false

        field :height, -> { Integer }, optional: true, nullable: false

        field :length, -> { Integer }, optional: false, nullable: false

        field :package_type, -> { Whop_sdk::Shipments::Types::CreateQuoteShipmentsRequestParcelPackageType }, optional: true, nullable: false

        field :weight, -> { Integer }, optional: false, nullable: false

        field :weight_unit, -> { Whop_sdk::Shipments::Types::CreateQuoteShipmentsRequestParcelWeightUnit }, optional: false, nullable: false

        field :width, -> { Integer }, optional: false, nullable: false
      end
    end
  end
end
