# frozen_string_literal: true

module Whop_sdk
  module AdGroups
    module Types
      class PostAdGroupUpdatedPayloadData < Internal::Types::Model
        field :ad_campaign, -> { Whop_sdk::Types::AdEntityReference }, optional: false, nullable: false

        field :audiences, -> { Whop_sdk::Types::AdGroupAudiences }, optional: false, nullable: false

        field :bid_type, -> { Whop_sdk::AdGroups::Types::PostAdGroupUpdatedPayloadDataBidType }, optional: false, nullable: true

        field :budget_amount, -> { Integer }, optional: false, nullable: true

        field :budget_amount_local, -> { Integer }, optional: false, nullable: true

        field :budget_currency, -> { String }, optional: false, nullable: false

        field :budget_type, -> { Whop_sdk::AdGroups::Types::PostAdGroupUpdatedPayloadDataBudgetType }, optional: false, nullable: true

        field :conversion_event, -> { Whop_sdk::Types::ConversionEvent }, optional: false, nullable: true

        field :created_at, -> { String }, optional: false, nullable: false

        field :delivery_schedule, -> { Whop_sdk::Types::AdGroupDeliverySchedule }, optional: false, nullable: true

        field :delivery_status, -> { Whop_sdk::AdGroups::Types::PostAdGroupUpdatedPayloadDataDeliveryStatus }, optional: false, nullable: false

        field :demographics, -> { Whop_sdk::Types::AdGroupDemographics }, optional: false, nullable: false

        field :desired_cost_per_result, -> { Integer }, optional: false, nullable: true

        field :devices, -> { Whop_sdk::Types::AdGroupDevices }, optional: false, nullable: false

        field :ends_at, -> { String }, optional: false, nullable: true

        field :id, -> { String }, optional: false, nullable: false

        field :issues, -> { Internal::Types::Array[Whop_sdk::Types::AdPlatformIssue] }, optional: false, nullable: false

        field :keywords, -> { Internal::Types::Array[Whop_sdk::Types::AdGroupKeyword] }, optional: true, nullable: false

        field :languages, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :learning_progress, -> { Whop_sdk::Types::AdGroupLearningProgress }, optional: false, nullable: true

        field :medium, -> { Whop_sdk::AdGroups::Types::PostAdGroupUpdatedPayloadDataMedium }, optional: false, nullable: true

        field :next_schedule_change_at, -> { String }, optional: false, nullable: true

        field :regions, -> { Whop_sdk::Types::AdGroupRegions }, optional: false, nullable: false

        field :starts_at, -> { String }, optional: false, nullable: true

        field :status, -> { Whop_sdk::AdGroups::Types::PostAdGroupUpdatedPayloadDataStatus }, optional: false, nullable: false

        field :title, -> { String }, optional: false, nullable: true

        field :updated_at, -> { String }, optional: false, nullable: false
      end
    end
  end
end
