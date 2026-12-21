# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      # Total in USD for this ad so far this hour, to the cent, including your margin. For a 5% margin on a 100.00 daily
      # budget, spend 95.00 on ads and report 100.00 across the day.
      class ReportStatsAdsRequestSpend < Internal::Types::Model
        extend Whop_sdk::Internal::Types::Union

        member -> { Integer }

        member -> { String }
      end
    end
  end
end
