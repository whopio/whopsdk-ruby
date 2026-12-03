# frozen_string_literal: true

module Whop_sdk
  module Types
    module StatsColumnAggregation
      extend Whop_sdk::Internal::Types::Enum

      SUM = "sum"
      AVERAGE = "average"
      LAST = "last"
    end
  end
end
