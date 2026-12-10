# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Preferences
      module Types
        module UpdatePreferencesResponseMerchantOfRecord
          extend Whop_sdk::Internal::Types::Enum

          WHOP = "whop"
          PENDING = "pending"
          REJECTED = "rejected"
          ACCOUNT = "account"
        end
      end
    end
  end
end
