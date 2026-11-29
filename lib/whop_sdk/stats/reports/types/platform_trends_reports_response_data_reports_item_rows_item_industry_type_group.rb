# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Reports
      module Types
        # Slug linking the row's `industry_type` with related industry types under other business types, such as trading
        # courses and trading bots. Rides on `industry_type` rows.
        class PlatformTrendsReportsResponseDataReportsItemRowsItemIndustryTypeGroup < Internal::Types::Model
          field :id, -> { String }, optional: false, nullable: false

          field :name, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end
