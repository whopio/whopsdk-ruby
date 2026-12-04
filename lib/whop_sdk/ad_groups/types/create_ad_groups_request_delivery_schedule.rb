# frozen_string_literal: true

module Whop_sdk
  module AdGroups
    module Types
      # Hours the ad group runs in each week, keyed by day, in the account's scheduling time zone. Each window runs from
      # `start` to `end` on the hour, with `24:00` for midnight. A day's windows can't overlap or touch. A day that's
      # empty or left out doesn't run. The schedule is replaced as a whole. `null` runs at every hour. Can't be set
      # while the ad group's campaign runs on its own schedule.
      class CreateAdGroupsRequestDeliverySchedule < Internal::Types::Model
        field :friday, -> { Internal::Types::Array[Whop_sdk::AdGroups::Types::CreateAdGroupsRequestDeliveryScheduleFridayItem] }, optional: true, nullable: false

        field :monday, -> { Internal::Types::Array[Whop_sdk::AdGroups::Types::CreateAdGroupsRequestDeliveryScheduleMondayItem] }, optional: true, nullable: false

        field :saturday, -> { Internal::Types::Array[Whop_sdk::AdGroups::Types::CreateAdGroupsRequestDeliveryScheduleSaturdayItem] }, optional: true, nullable: false

        field :sunday, -> { Internal::Types::Array[Whop_sdk::AdGroups::Types::CreateAdGroupsRequestDeliveryScheduleSundayItem] }, optional: true, nullable: false

        field :thursday, -> { Internal::Types::Array[Whop_sdk::AdGroups::Types::CreateAdGroupsRequestDeliveryScheduleThursdayItem] }, optional: true, nullable: false

        field :tuesday, -> { Internal::Types::Array[Whop_sdk::AdGroups::Types::CreateAdGroupsRequestDeliveryScheduleTuesdayItem] }, optional: true, nullable: false

        field :wednesday, -> { Internal::Types::Array[Whop_sdk::AdGroups::Types::CreateAdGroupsRequestDeliveryScheduleWednesdayItem] }, optional: true, nullable: false
      end
    end
  end
end
