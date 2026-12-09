# frozen_string_literal: true

module Whop_sdk
  module Types
    class PaymentTaxJurisdiction < Internal::Types::Model
      field :amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: false

      field :label, -> { String }, optional: false, nullable: true

      field :level, -> { Whop_sdk::Types::PaymentTaxJurisdictionLevel }, optional: false, nullable: true

      field :name, -> { String }, optional: false, nullable: false

      field :percentage, -> { Integer }, optional: false, nullable: true

      field :tax_kind, -> { String }, optional: false, nullable: true

      field :taxable_amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: false
    end
  end
end
