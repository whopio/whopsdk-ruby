# frozen_string_literal: true

module Whop_sdk
  module Types
    # The provider limit that stopped the payout. `type` is `amount` for a monetary cap or `count` for a transaction
    # count cap.
    class PayoutFailureLimit < Internal::Types::Model
      extend Whop_sdk::Internal::Types::Union

      discriminant :type

      member -> { Whop_sdk::Types::PayoutFailureLimitAmount }, key: "AMOUNT"

      member -> { Whop_sdk::Types::PayoutFailureLimitCount }, key: "COUNT"
    end
  end
end
