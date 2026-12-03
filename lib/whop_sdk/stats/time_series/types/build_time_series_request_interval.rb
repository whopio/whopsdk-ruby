# frozen_string_literal: true

module Whop_sdk
  module Stats
    module TimeSeries
      module Types
        module BuildTimeSeriesRequestInterval
          extend Whop_sdk::Internal::Types::Enum

          HOUR = "hour"
          DAY = "day"
          WEEK = "week"
          MONTH = "month"
          YEAR = "year"
        end
      end
    end
  end
end
