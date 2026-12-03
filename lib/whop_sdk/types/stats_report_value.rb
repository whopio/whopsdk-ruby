# frozen_string_literal: true

module Whop_sdk
  module Types
    # One column of a stats row. A property is an object with its `id` and `name`. A `currency` metric is a Money
    # object. Other metrics are numbers. `null` when a metric has no value for the row.
    class StatsReportValue < Internal::Types::Model
      extend Whop_sdk::Internal::Types::Union

      member -> { Whop_sdk::Types::StatsPropertyValue }

      member -> { Whop_sdk::Types::Money }

      member -> { Integer }
    end
  end
end
