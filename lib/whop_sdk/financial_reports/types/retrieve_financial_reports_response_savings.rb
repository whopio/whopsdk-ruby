# frozen_string_literal: true

module Whop_sdk
  module FinancialReports
    module Types
      # Savings shares and share prices behind the `savings_revaluation` rows. Present on USD `balance_activity` reports
      # for one account when the account held or swapped savings shares in the period. Absent when the request filters
      # by `line_types` or `direction`. To rebuild the `savings_revaluation` total, start with the closing shares times
      # the closing price. Subtract the opening shares times the opening price and the `value_swapped_in` amount, then
      # add the `value_swapped_out` amount.
      class RetrieveFinancialReportsResponseSavings < Internal::Types::Model
        field :closing_share_price, -> { String }, optional: false, nullable: true

        field :closing_shares, -> { String }, optional: false, nullable: false

        field :opening_share_price, -> { String }, optional: false, nullable: true

        field :opening_shares, -> { String }, optional: false, nullable: false

        field :shares_swapped_in, -> { String }, optional: false, nullable: false

        field :shares_swapped_out, -> { String }, optional: false, nullable: false

        field :value_swapped_in, -> { Whop_sdk::Types::Money }, optional: false, nullable: false

        field :value_swapped_out, -> { Whop_sdk::Types::Money }, optional: false, nullable: false
      end
    end
  end
end
