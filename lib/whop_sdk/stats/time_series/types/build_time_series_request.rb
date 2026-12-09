# frozen_string_literal: true

module Whop_sdk
  module Stats
    module TimeSeries
      module Types
        class BuildTimeSeriesRequest < Internal::Types::Model
          field :metric, -> { String }, optional: false, nullable: false

          field :additional_metrics, -> { String }, optional: true, nullable: false

          field :mode, -> { Whop_sdk::Stats::TimeSeries::Types::BuildTimeSeriesRequestMode }, optional: true, nullable: false

          field :account_id, -> { String }, optional: true, nullable: false

          field :account_ids, -> { String }, optional: true, nullable: false

          field :user_id, -> { String }, optional: true, nullable: false

          field :period, -> { String }, optional: true, nullable: false

          field :from, -> { String }, optional: true, nullable: false

          field :to, -> { String }, optional: true, nullable: false

          field :compare_to, -> { Whop_sdk::Stats::TimeSeries::Types::BuildTimeSeriesRequestCompareTo }, optional: true, nullable: false

          field :breakdown_by, -> { String }, optional: true, nullable: false

          field :breakdown_limit, -> { Integer }, optional: true, nullable: false

          field :window, -> { String }, optional: true, nullable: false

          field :interval, -> { Whop_sdk::Stats::TimeSeries::Types::BuildTimeSeriesRequestInterval }, optional: false, nullable: false
        end
      end
    end
  end
end
