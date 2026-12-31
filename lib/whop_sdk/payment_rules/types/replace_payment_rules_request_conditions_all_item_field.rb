# frozen_string_literal: true

module Whop_sdk
  module PaymentRules
    module Types
      module ReplacePaymentRulesRequestConditionsAllItemField
        extend Whop_sdk::Internal::Types::Enum

        RISK_SCORE = "risk_score"
        AMOUNT_IN_USD = "amount_in_usd"
        CARD_COUNTRY = "card_country"
        CARD_BRAND = "card_brand"
        CARD_FUNDING = "card_funding"
        CARD_BIN = "card_bin"
        CARD_CURRENCY_MATCH = "card_currency_match"
        BILLING_COUNTRY = "billing_country"
        BILLING_POSTAL_CODE = "billing_postal_code"
        BILLING_CITY = "billing_city"
        BILLING_STREET = "billing_street"
        CUSTOMER_EMAIL = "customer_email"
        EMAIL_DOMAIN = "email_domain"
        USER_AGE_HOURS = "user_age_hours"
        IP_ADDRESS = "ip_address"
        IP_COUNTRY = "ip_country"
        AVS_CHECK = "avs_check"
        CVV_CHECK = "cvv_check"
      end
    end
  end
end
