# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Reports
      module Types
        class BuildReportsRequest < Internal::Types::Model
          field :metric, -> { String }, optional: false, nullable: false

          field :additional_metrics, -> { String }, optional: true, nullable: false

          field :mode, -> { Whop_sdk::Stats::Reports::Types::BuildReportsRequestMode }, optional: true, nullable: false

          field :account_id, -> { String }, optional: true, nullable: false

          field :account_ids, -> { String }, optional: true, nullable: false

          field :user_id, -> { String }, optional: true, nullable: false

          field :period, -> { String }, optional: true, nullable: false

          field :from, -> { String }, optional: true, nullable: false

          field :to, -> { String }, optional: true, nullable: false

          field :compare_to, -> { Whop_sdk::Stats::Reports::Types::BuildReportsRequestCompareTo }, optional: true, nullable: false

          field :breakdown_by, -> { String }, optional: true, nullable: false

          field :breakdown_limit, -> { Integer }, optional: true, nullable: false

          field :window, -> { String }, optional: true, nullable: false

          field :aggregation, -> { Whop_sdk::Stats::Reports::Types::BuildReportsRequestAggregation }, optional: true, nullable: false

          field :interval, -> { String }, optional: true, nullable: false

          field :order, -> { String }, optional: true, nullable: false

          field :direction, -> { Whop_sdk::Stats::Reports::Types::BuildReportsRequestDirection }, optional: true, nullable: false

          field :first, -> { Integer }, optional: true, nullable: false

          field :after, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
