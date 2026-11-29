# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Reports
      module Types
        class PlatformTrendsReportsResponseDataReportsItemRowsItem < Internal::Types::Model
          field :account_country, -> { Whop_sdk::Stats::Reports::Types::PlatformTrendsReportsResponseDataReportsItemRowsItemAccountCountry }, optional: true, nullable: false

          field :aov, -> { Whop_sdk::Types::Money }, optional: true, nullable: false

          field :avg_business_age, -> { Integer }, optional: true, nullable: false

          field :avg_customer_age, -> { Integer }, optional: true, nullable: false

          field :avg_owner_age, -> { Integer }, optional: true, nullable: false

          field :business_age_band, -> { Whop_sdk::Stats::Reports::Types::PlatformTrendsReportsResponseDataReportsItemRowsItemBusinessAgeBand }, optional: true, nullable: false

          field :business_type, -> { Whop_sdk::Stats::Reports::Types::PlatformTrendsReportsResponseDataReportsItemRowsItemBusinessType }, optional: true, nullable: false

          field :businesses, -> { Integer }, optional: true, nullable: false

          field :checkout_conversion, -> { Integer }, optional: true, nullable: false

          field :checkouts, -> { Integer }, optional: true, nullable: false

          field :completed_checkouts, -> { Integer }, optional: true, nullable: false

          field :customer_age_band, -> { Whop_sdk::Stats::Reports::Types::PlatformTrendsReportsResponseDataReportsItemRowsItemCustomerAgeBand }, optional: true, nullable: false

          field :customer_country, -> { Whop_sdk::Stats::Reports::Types::PlatformTrendsReportsResponseDataReportsItemRowsItemCustomerCountry }, optional: true, nullable: false

          field :customers, -> { Integer }, optional: true, nullable: false

          field :gross_revenue, -> { Whop_sdk::Types::Money }, optional: true, nullable: false

          field :industry_type, -> { Whop_sdk::Stats::Reports::Types::PlatformTrendsReportsResponseDataReportsItemRowsItemIndustryType }, optional: true, nullable: false

          field :industry_type_group, -> { Whop_sdk::Stats::Reports::Types::PlatformTrendsReportsResponseDataReportsItemRowsItemIndustryTypeGroup }, optional: true, nullable: false

          field :median_gross_revenue, -> { Whop_sdk::Types::Money }, optional: true, nullable: false

          field :new_businesses, -> { Integer }, optional: true, nullable: false

          field :new_customers, -> { Integer }, optional: true, nullable: false

          field :order_value_band, -> { Whop_sdk::Stats::Reports::Types::PlatformTrendsReportsResponseDataReportsItemRowsItemOrderValueBand }, optional: true, nullable: false

          field :owner_age_band, -> { Whop_sdk::Stats::Reports::Types::PlatformTrendsReportsResponseDataReportsItemRowsItemOwnerAgeBand }, optional: true, nullable: false

          field :p10gross_revenue, -> { Whop_sdk::Types::Money }, optional: true, nullable: false, api_name: "p10_gross_revenue"

          field :p25gross_revenue, -> { Whop_sdk::Types::Money }, optional: true, nullable: false, api_name: "p25_gross_revenue"

          field :p75gross_revenue, -> { Whop_sdk::Types::Money }, optional: true, nullable: false, api_name: "p75_gross_revenue"

          field :p90gross_revenue, -> { Whop_sdk::Types::Money }, optional: true, nullable: false, api_name: "p90_gross_revenue"

          field :payment_started, -> { Integer }, optional: true, nullable: false

          field :payments, -> { Integer }, optional: true, nullable: false

          field :payments_per_customer_band, -> { Whop_sdk::Stats::Reports::Types::PlatformTrendsReportsResponseDataReportsItemRowsItemPaymentsPerCustomerBand }, optional: true, nullable: false

          field :product_category, -> { Whop_sdk::Stats::Reports::Types::PlatformTrendsReportsResponseDataReportsItemRowsItemProductCategory }, optional: true, nullable: false

          field :products, -> { Integer }, optional: true, nullable: false

          field :products_per_business_band, -> { Whop_sdk::Stats::Reports::Types::PlatformTrendsReportsResponseDataReportsItemRowsItemProductsPerBusinessBand }, optional: true, nullable: false

          field :repeat_rate, -> { Integer }, optional: true, nullable: false

          field :whop_index, -> { Integer }, optional: true, nullable: false
        end
      end
    end
  end
end
