# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      # The cost cap the ad runs under on your network now, in USD to the cent. It's the average cost per result the
      # network keeps the ad to. Omit or send `null` when it runs without one.
      class ReportStatsAdsRequestCostCap < Internal::Types::Model
        extend Whop_sdk::Internal::Types::Union

        member -> { Integer }

        member -> { String }
      end
    end
  end
end
