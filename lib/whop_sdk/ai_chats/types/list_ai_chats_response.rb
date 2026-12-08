# frozen_string_literal: true

module Whop_sdk
  module AiChats
    module Types
      class ListAiChatsResponse < Internal::Types::Model
        field :data, -> { Internal::Types::Array[Whop_sdk::Types::AiChatListItem] }, optional: false, nullable: false

        field :page_info, -> { Whop_sdk::AiChats::Types::ListAiChatsResponsePageInfo }, optional: false, nullable: false
      end
    end
  end
end
