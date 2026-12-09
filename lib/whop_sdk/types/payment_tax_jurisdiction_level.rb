# frozen_string_literal: true

module Whop_sdk
  module Types
    module PaymentTaxJurisdictionLevel
      extend Whop_sdk::Internal::Types::Enum

      COUNTRY = "country"
      STATE = "state"
      PROVINCE = "province"
      COUNTY = "county"
      CITY = "city"
      DISTRICT = "district"
      SPECIAL = "special"
    end
  end
end
