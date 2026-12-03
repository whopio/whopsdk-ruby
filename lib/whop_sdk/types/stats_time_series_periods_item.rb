# frozen_string_literal: true

module Whop_sdk
  module Types
    class StatsTimeSeriesPeriodsItem < Internal::Types::Model
      field :period, -> { Whop_sdk::Types::StatsPeriod }, optional: false, nullable: false

      field :rows, -> { Internal::Types::Array[Whop_sdk::Types::StatsTimeSeriesPeriodsItemRowsItem] }, optional: false, nullable: false
    end
  end
end
