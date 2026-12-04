# frozen_string_literal: true

module Whop_sdk
  module Types
    class StatsCohortsCohortsItemPointsItem < Internal::Types::Model
      field :age, -> { Integer }, optional: false, nullable: false

      field :complete, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :from, -> { String }, optional: false, nullable: false

      field :to, -> { String }, optional: false, nullable: false
    end
  end
end
