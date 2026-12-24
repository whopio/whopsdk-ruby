# frozen_string_literal: true

module Whop_sdk
  module AiChatMessages
    module Types
      class CreateAiChatMessagesRequest < Internal::Types::Model
        field :ai_chat_id, -> { String }, optional: false, nullable: false

        field :text, -> { String }, optional: false, nullable: false
      end
    end
  end
end
