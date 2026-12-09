# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Cohorts
      module Types
        class BuildCohortsRequest < Internal::Types::Model
          field :metric, -> { String }, optional: false, nullable: false

          field :additional_metrics, -> { String }, optional: true, nullable: false

          field :mode, -> { Whop_sdk::Stats::Cohorts::Types::BuildCohortsRequestMode }, optional: true, nullable: false

          field :account_id, -> { String }, optional: true, nullable: false

          field :user_id, -> { String }, optional: true, nullable: false

          field :period, -> { String }, optional: true, nullable: false

          field :from, -> { String }, optional: true, nullable: false

          field :to, -> { String }, optional: true, nullable: false

          field :anchor, -> { String }, optional: false, nullable: false

          field :interval, -> { Whop_sdk::Stats::Cohorts::Types::BuildCohortsRequestInterval }, optional: false, nullable: false

          field :ages, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
