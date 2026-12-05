# frozen_string_literal: true

module Whop_sdk
  module Imports
    module Types
      class ConfirmImportsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :products_visible, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :types, -> { Internal::Types::Array[Whop_sdk::Imports::Types::ConfirmImportsRequestTypesItem] }, optional: true, nullable: false
      end
    end
  end
end
