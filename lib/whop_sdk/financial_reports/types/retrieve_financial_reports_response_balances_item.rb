# frozen_string_literal: true

module Whop_sdk
  module FinancialReports
    module Types
      class RetrieveFinancialReportsResponseBalancesItem < Internal::Types::Model
        field :balance, -> { Whop_sdk::FinancialReports::Types::RetrieveFinancialReportsResponseBalancesItemBalance }, optional: false, nullable: false

        field :closing_balance, -> { Whop_sdk::Types::Money }, optional: false, nullable: false

        field :closing_units, -> { Whop_sdk::Types::Money }, optional: false, nullable: false

        field :currency, -> { String }, optional: false, nullable: false

        field :movements, -> { Internal::Types::Array[Whop_sdk::FinancialReports::Types::RetrieveFinancialReportsResponseBalancesItemMovementsItem] }, optional: false, nullable: false

        field :opening_balance, -> { Whop_sdk::Types::Money }, optional: false, nullable: false

        field :opening_units, -> { Whop_sdk::Types::Money }, optional: false, nullable: false
      end
    end
  end
end
