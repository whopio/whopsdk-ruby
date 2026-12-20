# frozen_string_literal: true

module Whop_sdk
  module Types
    module AccountTaxVatRegistrationStatus
      extend Whop_sdk::Internal::Types::Enum

      REGISTERED = "registered"
      NOT_REGISTERED = "not_registered"
      UNANSWERED = "unanswered"
    end
  end
end
