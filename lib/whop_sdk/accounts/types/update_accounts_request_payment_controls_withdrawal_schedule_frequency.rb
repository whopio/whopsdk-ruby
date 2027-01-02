# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Types
      module UpdateAccountsRequestPaymentControlsWithdrawalScheduleFrequency
        extend Whop_sdk::Internal::Types::Enum

        MANUAL = "manual"
        WEEKLY = "weekly"
        MONTHLY = "monthly"
        DAILY = "daily"
      end
    end
  end
end
