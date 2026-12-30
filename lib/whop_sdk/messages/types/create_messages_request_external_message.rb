# frozen_string_literal: true

module Whop_sdk
  module Messages
    module Types
      # Mail `content` to the customer as a handwritten card. The customer does not see it in the chat. Works only in a
      # support chat, with up to 500 characters and no emoji. The text can't be edited later. The account pays $3 with
      # its `handwritten_cards_payment_method` preference, and gets a refund if the card can't be mailed. Requires
      # `payment:manage`.
      class CreateMessagesRequestExternalMessage < Internal::Types::Model
        field :design_id, -> { String }, optional: false, nullable: false

        field :mailing_address_id, -> { String }, optional: false, nullable: false

        field :object, -> { Whop_sdk::Messages::Types::CreateMessagesRequestExternalMessageObject }, optional: false, nullable: false
      end
    end
  end
end
