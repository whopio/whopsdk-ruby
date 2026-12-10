# frozen_string_literal: true

module Whop_sdk
  module Types
    module AccountTaxValidationStatus
      extend Whop_sdk::Internal::Types::Enum

      UNVERIFIED = "unverified"
      CHECKING = "checking"
      VERIFIED = "verified"
      NEEDS_CORRECTION = "needs_correction"
    end
  end
end
