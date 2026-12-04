# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Types
      class ListStatsResponseDataItemCohortAnchorsItem < Internal::Types::Model
        field :anchor, -> { String }, optional: false, nullable: false

        field :intervals, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :mode, -> { Whop_sdk::Stats::Types::ListStatsResponseDataItemCohortAnchorsItemMode }, optional: false, nullable: false
      end
    end
  end
end
