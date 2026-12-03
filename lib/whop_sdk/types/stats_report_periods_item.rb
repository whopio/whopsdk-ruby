# frozen_string_literal: true

module Whop_sdk
  module Types
    class StatsReportPeriodsItem < Internal::Types::Model
      field :period, -> { Whop_sdk::Types::StatsPeriod }, optional: false, nullable: false

      field :rows, -> { Internal::Types::Array[Internal::Types::Hash[String, Whop_sdk::Types::StatsReportValue]] }, optional: false, nullable: false
    end
  end
end
