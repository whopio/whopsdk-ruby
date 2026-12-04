# frozen_string_literal: true

module Whop_sdk
  module Types
    class StatsCohorts < Internal::Types::Model
      field :anchor, -> { String }, optional: false, nullable: false

      field :cohorts, -> { Internal::Types::Array[Whop_sdk::Types::StatsCohortsCohortsItem] }, optional: false, nullable: false

      field :columns, -> { Internal::Types::Array[Whop_sdk::Types::StatsColumn] }, optional: false, nullable: false

      field :data_as_of, -> { String }, optional: false, nullable: false

      field :interval, -> { String }, optional: false, nullable: false
    end
  end
end
