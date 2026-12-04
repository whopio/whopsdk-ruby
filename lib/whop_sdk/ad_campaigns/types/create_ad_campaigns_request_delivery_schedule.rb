# frozen_string_literal: true

module Whop_sdk
  module AdCampaigns
    module Types
      # Hours the campaign runs in each week, keyed by day, in the account's scheduling time zone. Each window runs from
      # `start` to `end` on the hour, with `24:00` for midnight. A day's windows can't overlap or touch. A day that's
      # empty or left out doesn't run. The schedule is replaced as a whole. `null` runs at every hour. Only for
      # campaigns that own the budget. Setting one removes the schedules its ad groups set for themselves.
      class CreateAdCampaignsRequestDeliverySchedule < Internal::Types::Model
        field :friday, -> { Internal::Types::Array[Whop_sdk::AdCampaigns::Types::CreateAdCampaignsRequestDeliveryScheduleFridayItem] }, optional: true, nullable: false

        field :monday, -> { Internal::Types::Array[Whop_sdk::AdCampaigns::Types::CreateAdCampaignsRequestDeliveryScheduleMondayItem] }, optional: true, nullable: false

        field :saturday, -> { Internal::Types::Array[Whop_sdk::AdCampaigns::Types::CreateAdCampaignsRequestDeliveryScheduleSaturdayItem] }, optional: true, nullable: false

        field :sunday, -> { Internal::Types::Array[Whop_sdk::AdCampaigns::Types::CreateAdCampaignsRequestDeliveryScheduleSundayItem] }, optional: true, nullable: false

        field :thursday, -> { Internal::Types::Array[Whop_sdk::AdCampaigns::Types::CreateAdCampaignsRequestDeliveryScheduleThursdayItem] }, optional: true, nullable: false

        field :tuesday, -> { Internal::Types::Array[Whop_sdk::AdCampaigns::Types::CreateAdCampaignsRequestDeliveryScheduleTuesdayItem] }, optional: true, nullable: false

        field :wednesday, -> { Internal::Types::Array[Whop_sdk::AdCampaigns::Types::CreateAdCampaignsRequestDeliveryScheduleWednesdayItem] }, optional: true, nullable: false
      end
    end
  end
end
