# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Types
      # How often the account's balance withdraws automatically, and to which payout method. A platform can set it on
      # its subaccounts. Sending back the object from `GET` unchanged changes nothing.
      class UpdateAccountsRequestPaymentControlsWithdrawalSchedule < Internal::Types::Model
        field :day, -> { Integer }, optional: true, nullable: false

        field :frequency, -> { Whop_sdk::Accounts::Types::UpdateAccountsRequestPaymentControlsWithdrawalScheduleFrequency }, optional: true, nullable: false

        field :next_payout_date, -> { String }, optional: true, nullable: false

        field :payout_method_id, -> { String }, optional: true, nullable: false
      end
    end
  end
end
