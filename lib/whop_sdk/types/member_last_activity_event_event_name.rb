# frozen_string_literal: true

module Whop_sdk
  module Types
    module MemberLastActivityEventEventName
      extend Whop_sdk::Internal::Types::Enum

      PAYMENT_COMPLETED = "payment.completed"
      PAYMENT_DISPUTED = "payment.disputed"
      PAYMENT_RESOLUTION_CREATED = "payment.resolution.created"
      PIXEL_CHECKOUT_STARTED = "pixel.checkout_started"
      PIXEL_CUSTOM = "pixel.custom"
    end
  end
end
