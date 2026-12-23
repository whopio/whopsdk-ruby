# frozen_string_literal: true

module Whop_sdk
  module Cards
    module Types
      class CreateSessionCardsResponse < Internal::Types::Model
        field :card_id, -> { String }, optional: false, nullable: false

        field :name_on_card, -> { String }, optional: false, nullable: true

        field :object, -> { Whop_sdk::Cards::Types::CreateSessionCardsResponseObject }, optional: false, nullable: false

        field :session, -> { Whop_sdk::Cards::Types::CreateSessionCardsResponseSession }, optional: false, nullable: false
      end
    end
  end
end
