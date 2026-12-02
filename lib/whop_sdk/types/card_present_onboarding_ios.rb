# frozen_string_literal: true

module Whop_sdk
  module Types
    class CardPresentOnboardingIos < Internal::Types::Model
      field :object, -> { Whop_sdk::Types::CardPresentOnboardingIosObject }, optional: false, nullable: false

      field :status, -> { Whop_sdk::Types::CardPresentOnboardingIosStatus }, optional: false, nullable: false

      field :supported_countries, -> { Internal::Types::Array[String] }, optional: false, nullable: false
    end
  end
end
