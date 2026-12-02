# frozen_string_literal: true

module Whop_sdk
  module Types
    module CardPresentOnboardingAndroidStatus
      extend Whop_sdk::Internal::Types::Enum

      UNSUPPORTED = "unsupported"
      NEEDS_ONBOARDING = "needs_onboarding"
      PENDING = "pending"
      ACTIVE = "active"
    end
  end
end
