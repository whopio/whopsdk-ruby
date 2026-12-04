# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Types
      class ListStatsResponseDataItem < Internal::Types::Model
        field :aggregations, -> { Internal::Types::Array[Whop_sdk::Stats::Types::ListStatsResponseDataItemAggregationsItem] }, optional: false, nullable: false

        field :cohort_anchors, -> { Internal::Types::Array[Whop_sdk::Stats::Types::ListStatsResponseDataItemCohortAnchorsItem] }, optional: false, nullable: false

        field :cumulative_windows, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :description, -> { String }, optional: false, nullable: true

        field :intervals, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :is_live, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :key, -> { String }, optional: false, nullable: false

        field :mode_params, -> { Internal::Types::Array[Whop_sdk::Stats::Types::ListStatsResponseDataItemModeParamsItem] }, optional: false, nullable: false

        field :modes, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :properties, -> { Internal::Types::Array[Whop_sdk::Stats::Types::ListStatsResponseDataItemPropertiesItem] }, optional: false, nullable: false

        field :unit, -> { Whop_sdk::Stats::Types::ListStatsResponseDataItemUnit }, optional: false, nullable: false
      end
    end
  end
end
