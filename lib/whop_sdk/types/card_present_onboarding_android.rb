# frozen_string_literal: true

module Whop_sdk
  module Types
    class CardPresentOnboardingAndroid < Internal::Types::Model
      field :object, -> { Whop_sdk::Types::CardPresentOnboardingAndroidObject }, optional: false, nullable: false

      field :status, -> { Whop_sdk::Types::CardPresentOnboardingAndroidStatus }, optional: false, nullable: false

      field :supported_countries, -> { Internal::Types::Array[String] }, optional: false, nullable: false
    end
  end
end
