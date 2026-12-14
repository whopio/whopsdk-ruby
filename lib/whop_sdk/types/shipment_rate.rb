# frozen_string_literal: true

module Whop_sdk
  module Types
    class ShipmentRate < Internal::Types::Model
      field :amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: false

      field :carrier, -> { String }, optional: false, nullable: false

      field :estimated_days, -> { Integer }, optional: false, nullable: true

      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :service, -> { String }, optional: false, nullable: false
    end
  end
end
