# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      # The USD to be paid for this value in the hour so far, to the cent, like the hour's own `spend`.
      class ReportStatsAdsRequestBreakdownsItemSpend < Internal::Types::Model
        extend Whop_sdk::Internal::Types::Union

        member -> { Integer }

        member -> { String }
      end
    end
  end
end
