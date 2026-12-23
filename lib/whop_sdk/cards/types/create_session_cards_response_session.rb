# frozen_string_literal: true

module Whop_sdk
  module Cards
    module Types
      # The Basis Theory token that holds the card details.
      class CreateSessionCardsResponseSession < Internal::Types::Model
        field :expires_at, -> { String }, optional: false, nullable: false

        field :has_pin, -> { Internal::Types::Boolean }, optional: false, nullable: true

        field :pin_included, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :token_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
