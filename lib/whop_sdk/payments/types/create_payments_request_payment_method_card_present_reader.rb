# frozen_string_literal: true

module Whop_sdk
  module Payments
    module Types
      module CreatePaymentsRequestPaymentMethodCardPresentReader
        extend Whop_sdk::Internal::Types::Enum

        TAP_TO_PAY = "tap_to_pay"
        BLUETOOTH_READER = "bluetooth_reader"
        SMART_READER = "smart_reader"
      end
    end
  end
end
