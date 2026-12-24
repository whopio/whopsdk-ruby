# frozen_string_literal: true

module Whop_sdk
  module Types
    class AiChatMessage < Internal::Types::Model
      field :ai_chat_id, -> { String }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false

      field :id, -> { String }, optional: false, nullable: false

      field :role, -> { Whop_sdk::Types::AiChatMessageRole }, optional: false, nullable: false

      field :text, -> { String }, optional: false, nullable: true
    end
  end
end
