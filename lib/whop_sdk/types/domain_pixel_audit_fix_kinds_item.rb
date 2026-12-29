# frozen_string_literal: true

module Whop_sdk
  module Types
    module DomainPixelAuditFixKindsItem
      extend Whop_sdk::Internal::Types::Enum

      TRACKING = "tracking"
      GOAL = "goal"
      LANDING_PAGE = "landing_page"
      BUDGET = "budget"
      OFFER = "offer"
      SETTINGS = "settings"
      COST_TARGET = "cost_target"
      NETWORK_COPY = "network_copy"
      COPY_DELIVERY = "copy_delivery"
      DELIVERY = "delivery"
      CREATIVE = "creative"
      OTHER = "other"
    end
  end
end
