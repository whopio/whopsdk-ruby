# frozen_string_literal: true

module Whop_sdk
  module Types
    class StatsColumn < Internal::Types::Model
      field :aggregation, -> { Whop_sdk::Types::StatsColumnAggregation }, optional: true, nullable: false

      field :key, -> { String }, optional: false, nullable: false

      field :type, -> { Whop_sdk::Types::StatsColumnType }, optional: false, nullable: false

      field :unit, -> { Whop_sdk::Types::StatsColumnUnit }, optional: true, nullable: false
    end
  end
end
