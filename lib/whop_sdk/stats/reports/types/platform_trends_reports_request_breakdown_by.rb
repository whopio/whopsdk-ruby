# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Reports
      module Types
        module PlatformTrendsReportsRequestBreakdownBy
          extend Whop_sdk::Internal::Types::Enum

          BUSINESS_TYPE = "business_type"
          INDUSTRY_TYPE = "industry_type"
          PRODUCT_CATEGORY = "product_category"
          ACCOUNT_COUNTRY = "account_country"
          CUSTOMER_COUNTRY = "customer_country"
          ORDER_VALUE_BAND = "order_value_band"
          CUSTOMER_AGE_BAND = "customer_age_band"
          OWNER_AGE_BAND = "owner_age_band"
          BUSINESS_AGE_BAND = "business_age_band"
          PRODUCTS_PER_BUSINESS_BAND = "products_per_business_band"
          PAYMENTS_PER_CUSTOMER_BAND = "payments_per_customer_band"
        end
      end
    end
  end
end
