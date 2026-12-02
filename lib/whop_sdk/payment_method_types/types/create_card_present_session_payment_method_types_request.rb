# frozen_string_literal: true

module Whop_sdk
  module PaymentMethodTypes
    module Types
      class CreateCardPresentSessionPaymentMethodTypesRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: false, nullable: false

        field :platform, -> { Whop_sdk::PaymentMethodTypes::Types::CreateCardPresentSessionPaymentMethodTypesRequestPlatform }, optional: false, nullable: false
      end
    end
  end
end
