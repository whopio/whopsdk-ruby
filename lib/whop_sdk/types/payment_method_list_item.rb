# frozen_string_literal: true

module Whop_sdk
  module Types
    # A saved payment method in a list. `typename` picks the schema, and each type keeps its details under a key of its
    # own, such as `card`.
    class PaymentMethodListItem < Internal::Types::Model
      extend Whop_sdk::Internal::Types::Union

      discriminant :typename

      member -> { Whop_sdk::Types::BasePaymentMethod }, key: "BASE_PAYMENT_METHOD"

      member -> { Whop_sdk::Types::CardPaymentMethod }, key: "CARD_PAYMENT_METHOD"

      member -> { Whop_sdk::Types::CashappPaymentMethod }, key: "CASHAPP_PAYMENT_METHOD"

      member -> { Whop_sdk::Types::IdealPaymentMethod }, key: "IDEAL_PAYMENT_METHOD"

      member -> { Whop_sdk::Types::SepaDebitPaymentMethod }, key: "SEPA_DEBIT_PAYMENT_METHOD"

      member -> { Whop_sdk::Types::UsBankAccountPaymentMethod }, key: "US_BANK_ACCOUNT_PAYMENT_METHOD"
    end
  end
end
