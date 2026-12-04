# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Types
      class ListStatsResponseDataItemModeParamsItem < Internal::Types::Model
        field :mode, -> { Whop_sdk::Stats::Types::ListStatsResponseDataItemModeParamsItemMode }, optional: false, nullable: false

        field :params, -> { Internal::Types::Array[Whop_sdk::Stats::Types::ListStatsResponseDataItemModeParamsItemParamsItem] }, optional: false, nullable: false
      end
    end
  end
end
