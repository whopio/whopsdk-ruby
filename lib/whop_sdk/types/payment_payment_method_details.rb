# frozen_string_literal: true

module Whop_sdk
  module Types
    class PaymentPaymentMethodDetails < Internal::Types::Model
      field :card_issuer_currency, -> { String }, optional: false, nullable: true

      field :card_prepaid, -> { Internal::Types::Boolean }, optional: false, nullable: true

      field :card_regulated, -> { Internal::Types::Boolean }, optional: false, nullable: true

      field :card_sca_required, -> { Internal::Types::Boolean }, optional: false, nullable: true

      field :card_segment, -> { String }, optional: false, nullable: true

      field :liability_shifted, -> { Internal::Types::Boolean }, optional: false, nullable: true

      field :three_ds_electronic_commerce_indicator, -> { String }, optional: false, nullable: true

      field :three_ds_pares_status, -> { String }, optional: false, nullable: true

      field :three_ds_version, -> { String }, optional: false, nullable: true
    end
  end
end
