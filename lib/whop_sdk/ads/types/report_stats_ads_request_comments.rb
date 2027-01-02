# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      # Comments on the ad in the hour so far. Zero when left out, which replaces comments already recorded for the
      # hour.
      class ReportStatsAdsRequestComments < Internal::Types::Model
        extend Whop_sdk::Internal::Types::Union

        member -> { Integer }

        member -> { String }
      end
    end
  end
end
