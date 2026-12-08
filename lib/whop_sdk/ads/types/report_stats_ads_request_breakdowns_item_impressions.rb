# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      # This value's impressions in the hour so far. Zero when left out.
      class ReportStatsAdsRequestBreakdownsItemImpressions < Internal::Types::Model
        extend Whop_sdk::Internal::Types::Union

        member -> { Integer }

        member -> { String }
      end
    end
  end
end
