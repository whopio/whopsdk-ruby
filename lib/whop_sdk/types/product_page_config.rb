# frozen_string_literal: true

module Whop_sdk
  module Types
    class ProductPageConfig < Internal::Types::Model
      field :accent_color, -> { Whop_sdk::Types::ProductPageConfigAccentColor }, optional: false, nullable: true

      field :show_reviews, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :show_sale_banner, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :strike_through_percentage, -> { Integer }, optional: false, nullable: true
    end
  end
end
