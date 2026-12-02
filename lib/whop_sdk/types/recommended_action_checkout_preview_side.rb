# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionCheckoutPreviewSide < Internal::Types::Model
      field :branding, -> { Whop_sdk::Types::CheckoutSessionBranding }, optional: false, nullable: true

      field :payment_method_configuration, -> { Whop_sdk::Types::CheckoutSessionPaymentMethodConfiguration }, optional: false, nullable: true
    end
  end
end
