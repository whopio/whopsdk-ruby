# frozen_string_literal: true

module Whop_sdk
  module Types
    class Article < Internal::Types::Model
      field :attachments, -> { Internal::Types::Array[Whop_sdk::Types::File] }, optional: false, nullable: false

      field :body, -> { String }, optional: false, nullable: true

      field :categories, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :color, -> { String }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false

      field :created_by_user_id, -> { String }, optional: false, nullable: true

      field :description, -> { String }, optional: false, nullable: true

      field :experience_id, -> { String }, optional: false, nullable: false

      field :external_id, -> { String }, optional: false, nullable: true

      field :icon, -> { String }, optional: false, nullable: true

      field :id, -> { String }, optional: false, nullable: false

      field :links, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :thumbnail, -> { Whop_sdk::Types::File }, optional: false, nullable: true

      field :title, -> { String }, optional: false, nullable: false

      field :updated_at, -> { String }, optional: false, nullable: false
    end
  end
end
