# frozen_string_literal: true

module Whop_sdk
  module Types
    module ShipmentLabelStatus
      extend Whop_sdk::Internal::Types::Enum

      AWAITING_PAYMENT = "awaiting_payment"
      PURCHASING = "purchasing"
      PURCHASED = "purchased"
      VOIDING = "voiding"
      VOIDED = "voided"
    end
  end
end
