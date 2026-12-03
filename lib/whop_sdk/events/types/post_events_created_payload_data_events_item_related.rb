# frozen_string_literal: true

module Whop_sdk
  module Events
    module Types
      # Records the event relates to. Left out when the event has none.
      class PostEventsCreatedPayloadDataEventsItemRelated < Internal::Types::Model
        field :line_items, -> { Internal::Types::Array[Whop_sdk::Types::ReceiptLineItem] }, optional: true, nullable: false
      end
    end
  end
end
