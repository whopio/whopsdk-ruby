# frozen_string_literal: true

module Whop_sdk
  module Types
    module AccountPreferencesMerchantOfRecord
      extend Whop_sdk::Internal::Types::Enum

      WHOP = "whop"
      PENDING = "pending"
      REJECTED = "rejected"
      ACCOUNT = "account"
    end
  end
end
