# frozen_string_literal: true

module Whop_sdk
  module Types
    class StatsTimeSeries < Internal::Types::Model
      field :breakdown_by, -> { String }, optional: false, nullable: true

      field :columns, -> { Internal::Types::Array[Whop_sdk::Types::StatsColumn] }, optional: false, nullable: false

      field :data_as_of, -> { String }, optional: false, nullable: false

      field :interval, -> { String }, optional: false, nullable: false

      field :periods, -> { Internal::Types::Array[Whop_sdk::Types::StatsTimeSeriesPeriodsItem] }, optional: false, nullable: false
    end
  end
end
