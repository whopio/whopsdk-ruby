# frozen_string_literal: true

module Whop_sdk
  module CheckoutConfigurations
    module Types
      class CreateCheckoutConfigurationsRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: true, nullable: false

        field :affiliate_code, -> { String }, optional: true, nullable: false

        field :checkout_styling, -> { Whop_sdk::CheckoutConfigurations::Types::CreateCheckoutConfigurationsRequestCheckoutStyling }, optional: true, nullable: false

        field :currency, -> { String }, optional: true, nullable: false

        field :metadata, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

        field :mode, -> { Whop_sdk::CheckoutConfigurations::Types::CreateCheckoutConfigurationsRequestMode }, optional: true, nullable: false

        field :payment_method_configuration, -> { Whop_sdk::CheckoutConfigurations::Types::CreateCheckoutConfigurationsRequestPaymentMethodConfiguration }, optional: true, nullable: false

        field :redirect_url, -> { String }, optional: true, nullable: false

        field :three_ds_level, -> { Whop_sdk::CheckoutConfigurations::Types::CreateCheckoutConfigurationsRequestThreeDsLevel }, optional: true, nullable: false

        field :trial_eligibility, -> { Whop_sdk::CheckoutConfigurations::Types::CreateCheckoutConfigurationsRequestTrialEligibility }, optional: true, nullable: false

        field :variant, -> { Whop_sdk::CheckoutConfigurations::Types::CreateCheckoutConfigurationsRequestVariant }, optional: true, nullable: false

        field :variant_id, -> { String }, optional: true, nullable: false
      end
    end
  end
end
