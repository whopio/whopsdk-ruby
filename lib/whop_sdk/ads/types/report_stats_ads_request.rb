# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      class ReportStatsAdsRequest < Internal::Types::Model
        field :ad_id, -> { String }, optional: false, nullable: false

        field :bid_cap, -> { Whop_sdk::Ads::Types::ReportStatsAdsRequestBidCap }, optional: true, nullable: false

        field :breakdowns, -> { Internal::Types::Array[Whop_sdk::Ads::Types::ReportStatsAdsRequestBreakdownsItem] }, optional: true, nullable: false

        field :comments, -> { Whop_sdk::Ads::Types::ReportStatsAdsRequestComments }, optional: true, nullable: false

        field :cost_cap, -> { Whop_sdk::Ads::Types::ReportStatsAdsRequestCostCap }, optional: true, nullable: false

        field :hour_started_at, -> { String }, optional: false, nullable: false

        field :impressions, -> { Whop_sdk::Ads::Types::ReportStatsAdsRequestImpressions }, optional: true, nullable: false

        field :likes, -> { Whop_sdk::Ads::Types::ReportStatsAdsRequestLikes }, optional: true, nullable: false

        field :shares, -> { Whop_sdk::Ads::Types::ReportStatsAdsRequestShares }, optional: true, nullable: false

        field :spend, -> { Whop_sdk::Ads::Types::ReportStatsAdsRequestSpend }, optional: true, nullable: false
      end
    end
  end
end
