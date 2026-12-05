# frozen_string_literal: true

module Whop_sdk
  module Types
    class Import < Internal::Types::Model
      field :account_id, -> { String }, optional: false, nullable: false

      field :completed_at, -> { String }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false

      field :error_count, -> { Integer }, optional: false, nullable: false

      field :error_message, -> { String }, optional: false, nullable: true

      field :errors, -> { Internal::Types::Array[Whop_sdk::Types::ImportFailure] }, optional: false, nullable: false

      field :id, -> { String }, optional: false, nullable: false

      field :preview, -> { Internal::Types::Array[Whop_sdk::Types::ImportPreview] }, optional: false, nullable: false

      field :results, -> { Internal::Types::Array[Whop_sdk::Types::ImportCount] }, optional: false, nullable: false

      field :source, -> { Whop_sdk::Types::ImportSource }, optional: false, nullable: false

      field :started_at, -> { String }, optional: false, nullable: true

      field :status, -> { Whop_sdk::Types::ImportStatus }, optional: false, nullable: false

      field :types, -> { Internal::Types::Array[Whop_sdk::Types::ImportTypesItem] }, optional: false, nullable: false

      field :updated_at, -> { String }, optional: false, nullable: false

      field :url, -> { String }, optional: false, nullable: true
    end
  end
end
