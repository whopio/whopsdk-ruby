# frozen_string_literal: true

module Whop_sdk
  module Types
    class AccountCardPresentReadiness < Internal::Types::Model
      field :platform, -> { Whop_sdk::Types::AccountCardPresentReadinessPlatform }, optional: false, nullable: false

      field :status, -> { Whop_sdk::Types::AccountCardPresentReadinessStatus }, optional: false, nullable: false

      field :supported_countries, -> { Internal::Types::Array[String] }, optional: false, nullable: false
    end
  end
end
