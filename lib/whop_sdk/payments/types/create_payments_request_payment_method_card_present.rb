# frozen_string_literal: true

module Whop_sdk
  module Payments
    module Types
      # Required when `type` is `card_present`.
      class CreatePaymentsRequestPaymentMethodCardPresent < Internal::Types::Model
        field :platform, -> { Whop_sdk::Payments::Types::CreatePaymentsRequestPaymentMethodCardPresentPlatform }, optional: false, nullable: false

        field :reader, -> { Whop_sdk::Payments::Types::CreatePaymentsRequestPaymentMethodCardPresentReader }, optional: true, nullable: false

        field :send_receipt_email, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
