# frozen_string_literal: true

module Whop_sdk
  module Types
    class StatsCohortsCohortsItem < Internal::Types::Model
      field :cohort, -> { String }, optional: false, nullable: false

      field :points, -> { Internal::Types::Array[Whop_sdk::Types::StatsCohortsCohortsItemPointsItem] }, optional: false, nullable: false

      field :size, -> { Integer }, optional: false, nullable: true
    end
  end
end
