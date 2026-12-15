# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Types
      # Who sets the subaccount's reserve, and the reserve itself. Send `set_by` `platform` with `percentage` to take
      # the reserve, or `set_by` `whop` to hand it back to Whop. Only the platform that covers this subaccount's
      # negative balances can change it, with its API key. Sending back the object from `GET` unchanged, or without
      # `set_by`, changes nothing. A reserve applies to payments from now on and doesn't release funds already in
      # reserve.
      class UpdateAccountsRequestPaymentControlsReserve < Internal::Types::Model
        field :amount, -> { Whop_sdk::Accounts::Types::UpdateAccountsRequestPaymentControlsReserveAmount }, optional: true, nullable: false

        field :hold_period_days, -> { Integer }, optional: true, nullable: false

        field :percentage, -> { Integer }, optional: true, nullable: false

        field :set_by, -> { Whop_sdk::Accounts::Types::UpdateAccountsRequestPaymentControlsReserveSetBy }, optional: false, nullable: false
      end
    end
  end
end
