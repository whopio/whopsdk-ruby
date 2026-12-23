# frozen_string_literal: true

module Whop_sdk
  module AuthorizedRoles
    module Types
      class DeleteAuthorizedRolesResponse < Internal::Types::Model
        field :deleted, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
