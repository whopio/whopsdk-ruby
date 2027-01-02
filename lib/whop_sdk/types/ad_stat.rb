# frozen_string_literal: true

module Whop_sdk
  module Types
    class AdStat < Internal::Types::Model
      field :ad_campaign_id, -> { String }, optional: false, nullable: false

      field :ad_group_id, -> { String }, optional: false, nullable: false

      field :ad_id, -> { String }, optional: false, nullable: false

      field :bid_cap, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :breakdowns, -> { Internal::Types::Array[Whop_sdk::Types::AdStatBreakdown] }, optional: false, nullable: false

      field :clicks, -> { Integer }, optional: false, nullable: false

      field :comments, -> { Integer }, optional: false, nullable: false

      field :cost_cap, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :hour_started_at, -> { String }, optional: false, nullable: false

      field :impressions, -> { Integer }, optional: false, nullable: false

      field :likes, -> { Integer }, optional: false, nullable: false

      field :shares, -> { Integer }, optional: false, nullable: false

      field :spend, -> { Whop_sdk::Types::Money }, optional: false, nullable: false
    end
  end
end
