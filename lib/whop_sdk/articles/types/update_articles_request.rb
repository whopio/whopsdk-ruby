# frozen_string_literal: true

module Whop_sdk
  module Articles
    module Types
      class UpdateArticlesRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :attachments, -> { Internal::Types::Array[Whop_sdk::Articles::Types::UpdateArticlesRequestAttachmentsItem] }, optional: true, nullable: false

        field :body, -> { String }, optional: true, nullable: false

        field :categories, -> { Internal::Types::Array[String] }, optional: true, nullable: false

        field :color, -> { String }, optional: true, nullable: false

        field :description, -> { String }, optional: true, nullable: false

        field :external_id, -> { String }, optional: true, nullable: false

        field :icon, -> { String }, optional: true, nullable: false

        field :links, -> { Internal::Types::Array[String] }, optional: true, nullable: false

        field :thumbnail, -> { Whop_sdk::Articles::Types::UpdateArticlesRequestThumbnail }, optional: true, nullable: false

        field :title, -> { String }, optional: true, nullable: false
      end
    end
  end
end
