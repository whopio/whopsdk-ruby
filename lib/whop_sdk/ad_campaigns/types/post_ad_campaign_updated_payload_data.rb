# frozen_string_literal: true

module Whop_sdk
  module AdCampaigns
    module Types
      class PostAdCampaignUpdatedPayloadData < Internal::Types::Model
        field :account, -> { Whop_sdk::Types::StorefrontAccount }, optional: false, nullable: true

        field :account_ads_certifications, -> { Internal::Types::Array[Whop_sdk::Types::AdsCertification] }, optional: false, nullable: false

        field :allows_optimizations, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :bid_type, -> { Whop_sdk::AdCampaigns::Types::PostAdCampaignUpdatedPayloadDataBidType }, optional: true, nullable: false

        field :budget_amount, -> { Integer }, optional: false, nullable: true

        field :budget_amount_local, -> { Integer }, optional: false, nullable: true

        field :budget_currency, -> { String }, optional: false, nullable: false

        field :budget_optimization, -> { Whop_sdk::AdCampaigns::Types::PostAdCampaignUpdatedPayloadDataBudgetOptimization }, optional: false, nullable: true

        field :budget_type, -> { Whop_sdk::AdCampaigns::Types::PostAdCampaignUpdatedPayloadDataBudgetType }, optional: false, nullable: true

        field :campaign_type, -> { Whop_sdk::AdCampaigns::Types::PostAdCampaignUpdatedPayloadDataCampaignType }, optional: false, nullable: false

        field :created_at, -> { String }, optional: false, nullable: false

        field :delivery_schedule, -> { Whop_sdk::Types::AdGroupDeliverySchedule }, optional: false, nullable: true

        field :delivery_status, -> { Whop_sdk::AdCampaigns::Types::PostAdCampaignUpdatedPayloadDataDeliveryStatus }, optional: false, nullable: false

        field :desired_cost_per_result, -> { Integer }, optional: true, nullable: false

        field :effective_budget_amount, -> { Integer }, optional: false, nullable: true

        field :ends_at, -> { String }, optional: false, nullable: true

        field :id, -> { String }, optional: false, nullable: false

        field :issues, -> { Internal::Types::Array[Whop_sdk::Types::AdPlatformIssue] }, optional: false, nullable: false

        field :next_schedule_change_at, -> { String }, optional: false, nullable: true

        field :objective, -> { Whop_sdk::AdCampaigns::Types::PostAdCampaignUpdatedPayloadDataObjective }, optional: false, nullable: true

        field :special_ad_categories, -> { Internal::Types::Array[Whop_sdk::AdCampaigns::Types::PostAdCampaignUpdatedPayloadDataSpecialAdCategoriesItem] }, optional: false, nullable: false

        field :starts_at, -> { String }, optional: false, nullable: true

        field :status, -> { Whop_sdk::AdCampaigns::Types::PostAdCampaignUpdatedPayloadDataStatus }, optional: false, nullable: false

        field :target_cost_per_result, -> { Integer }, optional: false, nullable: true

        field :target_result_event, -> { String }, optional: false, nullable: true

        field :title, -> { String }, optional: false, nullable: false

        field :updated_at, -> { String }, optional: false, nullable: false
      end
    end
  end
end
