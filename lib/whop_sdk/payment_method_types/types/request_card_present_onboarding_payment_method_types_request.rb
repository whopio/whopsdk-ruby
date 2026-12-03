# frozen_string_literal: true

module Whop_sdk
  module PaymentMethodTypes
    module Types
      class RequestCardPresentOnboardingPaymentMethodTypesRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: true, nullable: false

        field :platform, -> { Whop_sdk::PaymentMethodTypes::Types::RequestCardPresentOnboardingPaymentMethodTypesRequestPlatform }, optional: false, nullable: false
      end
    end
  end
end
