# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      class ReportStatsAdsRequestBreakdownsItem < Internal::Types::Model
        field :dimension, -> { Whop_sdk::Ads::Types::ReportStatsAdsRequestBreakdownsItemDimension }, optional: false, nullable: false

        field :impressions, -> { Whop_sdk::Ads::Types::ReportStatsAdsRequestBreakdownsItemImpressions }, optional: true, nullable: false

        field :spend, -> { Whop_sdk::Ads::Types::ReportStatsAdsRequestBreakdownsItemSpend }, optional: false, nullable: false

        field :value, -> { String }, optional: false, nullable: false
      end
    end
  end
end
