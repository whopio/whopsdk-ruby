# frozen_string_literal: true

module Whop_sdk
  module CheckoutConfigurations
    module Types
      # Checkout appearance over the variant's and account's: hex colors, a font key and a corner shape.
      class CreateCheckoutConfigurationsRequestCheckoutStyling < Internal::Types::Model
        field :background_color, -> { String }, optional: true, nullable: false

        field :border_style, -> { Whop_sdk::CheckoutConfigurations::Types::CreateCheckoutConfigurationsRequestCheckoutStylingBorderStyle }, optional: true, nullable: false

        field :button_color, -> { String }, optional: true, nullable: false

        field :font_family, -> { String }, optional: true, nullable: false
      end
    end
  end
end
