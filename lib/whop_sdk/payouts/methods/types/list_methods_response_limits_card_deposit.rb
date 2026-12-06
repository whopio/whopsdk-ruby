# frozen_string_literal: true

module Whop_sdk
  module Payouts
    module Methods
      module Types
        # Caps for an instant deposit from this balance to the account's own Whop card. A card deposit has its own daily
        # allowance and restrictions, separate from a payout that leaves Whop. Null when the account has no approved
        # card.
        class ListMethodsResponseLimitsCardDeposit < Internal::Types::Model
          field :daily_amount_remaining, -> { Integer }, optional: false, nullable: true

          field :error_code, -> { Whop_sdk::Payouts::Methods::Types::ListMethodsResponseLimitsCardDepositErrorCode }, optional: false, nullable: true

          field :error_message, -> { String }, optional: false, nullable: true

          field :max_amount, -> { Integer }, optional: false, nullable: false

          field :resets_at, -> { String }, optional: false, nullable: true
        end
      end
    end
  end
end
