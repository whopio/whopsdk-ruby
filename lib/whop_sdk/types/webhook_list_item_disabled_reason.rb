# frozen_string_literal: true

module Whop_sdk
  module Types
    module WebhookListItemDisabledReason
      extend Whop_sdk::Internal::Types::Enum

      DELIVERY_FAILURES = "delivery_failures"
      BLOCKED_DESTINATION = "blocked_destination"
    end
  end
end
