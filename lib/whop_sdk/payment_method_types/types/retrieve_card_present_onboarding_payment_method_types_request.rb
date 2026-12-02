# frozen_string_literal: true

module Whop_sdk
  module PaymentMethodTypes
    module Types
      class RetrieveCardPresentOnboardingPaymentMethodTypesRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: true, nullable: false

        field :platform, -> { Whop_sdk::PaymentMethodTypes::Types::RetrieveCardPresentOnboardingPaymentMethodTypesRequestPlatform }, optional: false, nullable: false
      end
    end
  end
end
