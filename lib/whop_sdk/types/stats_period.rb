# frozen_string_literal: true

module Whop_sdk
  module Types
    # The period that answered, with the bounds of its data.
    class StatsPeriod < Internal::Types::Model
      field :from, -> { String }, optional: false, nullable: true

      field :key, -> { String }, optional: false, nullable: true

      field :time_zone, -> { String }, optional: false, nullable: false

      field :to, -> { String }, optional: false, nullable: false
    end
  end
end
