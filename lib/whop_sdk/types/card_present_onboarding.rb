# frozen_string_literal: true

module Whop_sdk
  module Types
    # Where an account stands with in-person collection on one Tap to Pay platform. `platform` picks the variant, so
    # switching on it gives you exactly that platform's answer.
    class CardPresentOnboarding < Internal::Types::Model
      extend Whop_sdk::Internal::Types::Union

      discriminant :platform

      member -> { Whop_sdk::Types::CardPresentOnboardingAndroid }, key: "ANDROID"

      member -> { Whop_sdk::Types::CardPresentOnboardingIos }, key: "IOS"
    end
  end
end
