# frozen_string_literal: true

module Whop_sdk
  module Types
    class ShipmentProduct < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :image_url, -> { String }, optional: false, nullable: true

      field :title, -> { String }, optional: false, nullable: false
    end
  end
end
