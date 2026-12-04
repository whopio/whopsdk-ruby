# frozen_string_literal: true

module Whop_sdk
  module Types
    module AccountReserveTypeType
      extend Whop_sdk::Internal::Types::Enum

      REGULAR = "regular"
      BNPL = "bnpl"
      SEQURA = "sequra"
      FRAUD_HOLD = "fraud_hold"
      PRESHIPMENT_HOLD = "preshipment_hold"
      SUBACCOUNT_NEGATIVE_BALANCES = "subaccount_negative_balances"
      PLATFORM_COLLATERAL = "platform_collateral"
    end
  end
end
