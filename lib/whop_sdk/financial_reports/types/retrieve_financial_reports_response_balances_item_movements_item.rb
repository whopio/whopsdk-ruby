# frozen_string_literal: true

module Whop_sdk
  module FinancialReports
    module Types
      class RetrieveFinancialReportsResponseBalancesItemMovementsItem < Internal::Types::Model
        field :amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: false

        field :counterpart_balance, -> { Whop_sdk::FinancialReports::Types::RetrieveFinancialReportsResponseBalancesItemMovementsItemCounterpartBalance }, optional: false, nullable: true

        field :line_category, -> { String }, optional: false, nullable: false

        field :units, -> { Whop_sdk::Types::Money }, optional: false, nullable: false
      end
    end
  end
end
