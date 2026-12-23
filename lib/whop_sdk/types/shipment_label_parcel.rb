# frozen_string_literal: true

module Whop_sdk
  module Types
    class ShipmentLabelParcel < Internal::Types::Model
      field :dimension_unit, -> { Whop_sdk::Types::ShipmentLabelParcelDimensionUnit }, optional: false, nullable: false

      field :height, -> { Integer }, optional: false, nullable: false

      field :length, -> { Integer }, optional: false, nullable: false

      field :package_type, -> { Whop_sdk::Types::ShipmentLabelParcelPackageType }, optional: false, nullable: false

      field :weight, -> { Integer }, optional: false, nullable: false

      field :weight_unit, -> { Whop_sdk::Types::ShipmentLabelParcelWeightUnit }, optional: false, nullable: false

      field :width, -> { Integer }, optional: false, nullable: false
    end
  end
end
