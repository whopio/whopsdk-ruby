# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Reports
      module Types
        module BuildReportsRequestAggregation
          extend Whop_sdk::Internal::Types::Enum

          SUM = "sum"
          AVERAGE = "average"
          LAST = "last"
        end
      end
    end
  end
end
