# frozen_string_literal: true

module Whop_sdk
  module PaymentMethodTypes
    module Types
      # A short-lived provider grant for collecting one payment method type.
      class CreateCardPresentSessionPaymentMethodTypesResponse < Internal::Types::Model
        field :object, -> { Whop_sdk::PaymentMethodTypes::Types::CreateCardPresentSessionPaymentMethodTypesResponseObject }, optional: false, nullable: false

        field :session, -> { Whop_sdk::Types::PaymentMethodTypeSessionCardPresentReader }, optional: false, nullable: false

        field :type, -> { Whop_sdk::PaymentMethodTypes::Types::CreateCardPresentSessionPaymentMethodTypesResponseType }, optional: false, nullable: false
      end
    end
  end
end
