# frozen_string_literal: true

module Whop_sdk
  module AiChatMessages
    module Types
      class ListAiChatMessagesResponse < Internal::Types::Model
        field :data, -> { Internal::Types::Array[Whop_sdk::Types::AiChatMessage] }, optional: false, nullable: false

        field :page_info, -> { Whop_sdk::AiChatMessages::Types::ListAiChatMessagesResponsePageInfo }, optional: false, nullable: false
      end
    end
  end
end
