# frozen_string_literal: true

module Whop_sdk
  module Types
    module AccountLinkUseCases
      extend Whop_sdk::Internal::Types::Enum

      ACCOUNT_ONBOARDING = "account_onboarding"
      PAYOUTS_PORTAL = "payouts_portal"
      CARDS_PORTAL = "cards_portal"
    end
  end
end
