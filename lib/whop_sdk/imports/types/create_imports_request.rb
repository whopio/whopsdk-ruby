# frozen_string_literal: true

module Whop_sdk
  module Imports
    module Types
      class CreateImportsRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: false, nullable: false

        field :file_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false

        field :products_visible, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :source, -> { Whop_sdk::Imports::Types::CreateImportsRequestSource }, optional: false, nullable: false

        field :types, -> { Internal::Types::Array[Whop_sdk::Imports::Types::CreateImportsRequestTypesItem] }, optional: true, nullable: false

        field :url, -> { String }, optional: true, nullable: false
      end
    end
  end
end
