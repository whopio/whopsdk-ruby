# frozen_string_literal: true

module Whop_sdk
  module Types
    module ImportFailureType
      extend Whop_sdk::Internal::Types::Enum

      CUSTOMERS = "customers"
      PRODUCTS = "products"
      QUOTES = "quotes"
      INVOICES = "invoices"
      SUBSCRIPTIONS = "subscriptions"
      PAYMENT_METHODS = "payment_methods"
    end
  end
end
