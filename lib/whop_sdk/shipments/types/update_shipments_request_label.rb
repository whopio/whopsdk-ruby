# frozen_string_literal: true

module Whop_sdk
  module Shipments
    module Types
      # Pass exactly one of `tracking_number` or `rate_id`.
      class UpdateShipmentsRequestLabel < Internal::Types::Model
        field :rate_id, -> { String }, optional: true, nullable: false

        field :tracking_number, -> { String }, optional: true, nullable: false
      end
    end
  end
end
