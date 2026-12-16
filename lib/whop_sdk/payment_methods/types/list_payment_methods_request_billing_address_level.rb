# frozen_string_literal: true

module Whop_sdk
  module PaymentMethods
    module Types
      module ListPaymentMethodsRequestBillingAddressLevel
        extend Whop_sdk::Internal::Types::Enum

        FULL = "full"
        MINIMAL = "minimal"
        NONE = "none"
      end
    end
  end
end
