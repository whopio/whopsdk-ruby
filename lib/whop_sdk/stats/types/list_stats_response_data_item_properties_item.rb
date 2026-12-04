# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Types
      class ListStatsResponseDataItemPropertiesItem < Internal::Types::Model
        field :breakdown_modes, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :description, -> { String }, optional: false, nullable: true

        field :key, -> { String }, optional: false, nullable: false

        field :modes, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end
