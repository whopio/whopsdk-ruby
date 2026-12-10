# frozen_string_literal: true

module Whop_sdk
  module Types
    module AccountMerchantOfRecord
      extend Whop_sdk::Internal::Types::Enum

      WHOP = "whop"
      PENDING = "pending"
      REJECTED = "rejected"
      ACCOUNT = "account"
    end
  end
end
