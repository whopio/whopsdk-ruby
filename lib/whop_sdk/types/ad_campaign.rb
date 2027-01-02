# frozen_string_literal: true

module Whop_sdk
  module Types
    class AdCampaign < Internal::Types::Model
      field :account, -> { Whop_sdk::Types::StorefrontAccount }, optional: false, nullable: true

      field :account_ads_certifications, -> { Internal::Types::Array[Whop_sdk::Types::AdsCertification] }, optional: false, nullable: false

      field :added_to_cart_value, -> { Integer }, optional: false, nullable: false

      field :added_to_carts, -> { Integer }, optional: false, nullable: false

      field :allows_optimizations, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :bid_type, -> { Whop_sdk::Types::AdCampaignBidType }, optional: true, nullable: false

      field :budget_amount, -> { Integer }, optional: false, nullable: true

      field :budget_amount_local, -> { Integer }, optional: false, nullable: true

      field :budget_currency, -> { String }, optional: false, nullable: false

      field :budget_optimization, -> { Whop_sdk::Types::AdCampaignBudgetOptimization }, optional: false, nullable: true

      field :budget_type, -> { Whop_sdk::Types::AdCampaignBudgetType }, optional: false, nullable: true

      field :campaign_type, -> { Whop_sdk::Types::AdCampaignCampaignType }, optional: false, nullable: false

      field :click_through_rate, -> { Integer }, optional: false, nullable: false

      field :clicks, -> { Integer }, optional: false, nullable: false

      field :comments, -> { Integer }, optional: false, nullable: false

      field :completed_registration_value, -> { Integer }, optional: false, nullable: false

      field :completed_registrations, -> { Integer }, optional: false, nullable: false

      field :contact_value, -> { Integer }, optional: false, nullable: false

      field :contacts, -> { Integer }, optional: false, nullable: false

      field :cost_per_added_to_cart, -> { Integer }, optional: false, nullable: true

      field :cost_per_click, -> { Integer }, optional: false, nullable: false

      field :cost_per_completed_registration, -> { Integer }, optional: false, nullable: true

      field :cost_per_contact, -> { Integer }, optional: false, nullable: true

      field :cost_per_lead, -> { Integer }, optional: false, nullable: true

      field :cost_per_mille, -> { Integer }, optional: false, nullable: false

      field :cost_per_purchase, -> { Integer }, optional: false, nullable: true

      field :cost_per_result, -> { Integer }, optional: false, nullable: true

      field :cost_per_schedule, -> { Integer }, optional: false, nullable: true

      field :cost_per_submitted_application, -> { Integer }, optional: false, nullable: true

      field :cost_per_unique_click, -> { Integer }, optional: false, nullable: true

      field :cost_per_viewed_content, -> { Integer }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false

      field :custom_conversions, -> { Integer }, optional: false, nullable: false

      field :custom_event_counts, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: false

      field :custom_event_values, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: false

      field :delivery_schedule, -> { Whop_sdk::Types::AdGroupDeliverySchedule }, optional: false, nullable: true

      field :delivery_status, -> { Whop_sdk::Types::AdCampaignDeliveryStatus }, optional: false, nullable: false

      field :desired_cost_per_result, -> { Integer }, optional: true, nullable: false

      field :effective_budget_amount, -> { Integer }, optional: false, nullable: true

      field :ends_at, -> { String }, optional: false, nullable: true

      field :frequency, -> { Integer }, optional: false, nullable: true

      field :id, -> { String }, optional: false, nullable: false

      field :impressions, -> { Integer }, optional: false, nullable: false

      field :issues, -> { Internal::Types::Array[Whop_sdk::Types::AdPlatformIssue] }, optional: false, nullable: false

      field :lead_value, -> { Integer }, optional: false, nullable: false

      field :leads, -> { Integer }, optional: false, nullable: false

      field :likes, -> { Integer }, optional: false, nullable: false

      field :link_clicks, -> { Integer }, optional: false, nullable: false

      field :next_schedule_change_at, -> { String }, optional: false, nullable: true

      field :objective, -> { Whop_sdk::Types::AdCampaignObjective }, optional: false, nullable: true

      field :purchase_value, -> { Integer }, optional: false, nullable: false

      field :purchases, -> { Integer }, optional: false, nullable: false

      field :reach, -> { Integer }, optional: false, nullable: false

      field :result_event, -> { Whop_sdk::Types::AdCampaignResultEvent }, optional: false, nullable: true

      field :result_event_name, -> { String }, optional: false, nullable: true

      field :results, -> { Integer }, optional: false, nullable: true

      field :return_on_ad_spend, -> { Integer }, optional: false, nullable: false

      field :schedule_value, -> { Integer }, optional: false, nullable: false

      field :schedules, -> { Integer }, optional: false, nullable: false

      field :shares, -> { Integer }, optional: false, nullable: false

      field :special_ad_categories, -> { Internal::Types::Array[Whop_sdk::Types::AdCampaignSpecialAdCategoriesItem] }, optional: false, nullable: false

      field :spend, -> { Integer }, optional: false, nullable: false

      field :spend_currency, -> { String }, optional: false, nullable: true

      field :starts_at, -> { String }, optional: false, nullable: true

      field :status, -> { Whop_sdk::Types::AdCampaignStatus }, optional: false, nullable: false

      field :submitted_application_value, -> { Integer }, optional: false, nullable: false

      field :submitted_applications, -> { Integer }, optional: false, nullable: false

      field :target_cost_per_result, -> { Integer }, optional: false, nullable: true

      field :target_result_event, -> { String }, optional: false, nullable: true

      field :title, -> { String }, optional: false, nullable: false

      field :unique_click_through_rate, -> { Integer }, optional: false, nullable: true

      field :unique_clicks, -> { Integer }, optional: false, nullable: false

      field :updated_at, -> { String }, optional: false, nullable: false

      field :viewed_content_value, -> { Integer }, optional: false, nullable: false

      field :viewed_contents, -> { Integer }, optional: false, nullable: false
    end
  end
end
