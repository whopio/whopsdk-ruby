# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Types
      # The total to hold in reserve now, in USD. Whop reserves or releases funds to reach it when it differs from the
      # amount you set before. It doesn't change later: new payments still add the `percentage`. Takes the money object
      # `GET` returns, and Whop ignores `decimals` and `display_decimals`.
      class UpdateAccountsRequestPaymentControlsReserveAmount < Internal::Types::Model
        field :amount, -> { String }, optional: false, nullable: false

        field :currency, -> { Whop_sdk::Accounts::Types::UpdateAccountsRequestPaymentControlsReserveAmountCurrency }, optional: false, nullable: false
      end
    end
  end
end
