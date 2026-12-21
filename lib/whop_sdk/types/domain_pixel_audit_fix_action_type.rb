# frozen_string_literal: true

module Whop_sdk
  module Types
    module DomainPixelAuditFixActionType
      extend Whop_sdk::Internal::Types::Enum

      PAUSE_AD_GROUP = "pause_ad_group"
      SET_DAILY_BUDGET = "set_daily_budget"
      RELAUNCH_WITH_CONVERSION_EVENT = "relaunch_with_conversion_event"
    end
  end
end
