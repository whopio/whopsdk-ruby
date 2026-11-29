# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Reports
      module Types
        module PlatformTrendsReportsRequestOrder
          extend Whop_sdk::Internal::Types::Enum

          GROSS_REVENUE = "gross_revenue"
          BUSINESSES = "businesses"
          PRODUCTS = "products"
          PAYMENTS = "payments"
          CUSTOMERS = "customers"
          AOV = "aov"
          REPEAT_RATE = "repeat_rate"
          MEDIAN_GROSS_REVENUE = "median_gross_revenue"
          NEW_BUSINESSES = "new_businesses"
          NEW_CUSTOMERS = "new_customers"
          AVG_BUSINESS_AGE = "avg_business_age"
          AVG_OWNER_AGE = "avg_owner_age"
          AVG_CUSTOMER_AGE = "avg_customer_age"
          P10GROSS_REVENUE = "p10_gross_revenue"
          P25GROSS_REVENUE = "p25_gross_revenue"
          P75GROSS_REVENUE = "p75_gross_revenue"
          P90GROSS_REVENUE = "p90_gross_revenue"
          WHOP_INDEX = "whop_index"
          CHECKOUTS = "checkouts"
          PAYMENT_STARTED = "payment_started"
          COMPLETED_CHECKOUTS = "completed_checkouts"
          CHECKOUT_CONVERSION = "checkout_conversion"
        end
      end
    end
  end
end
