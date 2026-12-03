# frozen_string_literal: true

module Whop_sdk
  module Messages
    module Types
      class SearchMessagesRequest < Internal::Types::Model
        field :kind, -> { Whop_sdk::Messages::Types::SearchMessagesRequestKindItem }, optional: true, nullable: false

        field :query, -> { String }, optional: true, nullable: false

        field :account_id, -> { String }, optional: true, nullable: false

        field :experience_id, -> { String }, optional: true, nullable: false

        field :channel_id, -> { String }, optional: true, nullable: false

        field :author_user_id, -> { String }, optional: true, nullable: false

        field :mentioned_user_ids, -> { String }, optional: true, nullable: false

        field :content_types, -> { Whop_sdk::Messages::Types::SearchMessagesRequestContentTypesItem }, optional: true, nullable: false

        field :pinned, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :message_type, -> { Whop_sdk::Messages::Types::SearchMessagesRequestMessageType }, optional: true, nullable: false

        field :created_after, -> { String }, optional: true, nullable: false

        field :created_before, -> { String }, optional: true, nullable: false

        field :order, -> { Whop_sdk::Messages::Types::SearchMessagesRequestOrder }, optional: true, nullable: false

        field :direction, -> { Whop_sdk::Messages::Types::SearchMessagesRequestDirection }, optional: true, nullable: false

        field :first, -> { Integer }, optional: true, nullable: false

        field :after, -> { String }, optional: true, nullable: false
      end
    end
  end
end
