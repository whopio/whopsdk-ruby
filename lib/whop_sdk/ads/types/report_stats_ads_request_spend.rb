# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      # Total in USD for this ad so far this hour, to the cent, including your margin. Required while the campaign is
      # still running. For a 5% margin on a 100.00 daily budget, spend 95.00 on ads and report 100.00 across the day.
      # After the campaign is completed, leave it out to keep the spend already recorded, or send that same spend. A
      # higher spend is refused.
      class ReportStatsAdsRequestSpend < Internal::Types::Model
        extend Whop_sdk::Internal::Types::Union

        member -> { Integer }

        member -> { String }
      end
    end
  end
end
