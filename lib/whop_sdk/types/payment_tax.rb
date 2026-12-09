# frozen_string_literal: true

module Whop_sdk
  module Types
    class PaymentTax < Internal::Types::Model
      field :amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :behavior, -> { Whop_sdk::Types::ReceiptTaxBehaviors }, optional: false, nullable: true

      field :breakdown, -> { Internal::Types::Array[Whop_sdk::Types::PaymentTaxJurisdiction] }, optional: false, nullable: true

      field :charged_amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :presentment_amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :refunded_amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: false
    end
  end
end
