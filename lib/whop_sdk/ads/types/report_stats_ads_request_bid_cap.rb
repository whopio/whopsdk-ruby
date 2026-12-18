# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      # The bid cap the ad runs under on your network now, in USD to the cent. It's the most the ad bids for a result.
      # Omit or send `null` when it runs without one.
      class ReportStatsAdsRequestBidCap < Internal::Types::Model
        extend Whop_sdk::Internal::Types::Union

        member -> { Integer }

        member -> { String }
      end
    end
  end
end
