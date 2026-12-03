# frozen_string_literal: true

module Whop_sdk
  module Stats
    module TimeSeries
      module Types
        class BuildTimeSeriesResponse < Internal::Types::Model
          field :data, -> { Whop_sdk::Types::StatsTimeSeries }, optional: false, nullable: false
        end
      end
    end
  end
end
