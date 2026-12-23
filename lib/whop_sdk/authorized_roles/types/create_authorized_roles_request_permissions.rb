# frozen_string_literal: true

module Whop_sdk
  module AuthorizedRoles
    module Types
      # The role's permissions.
      class CreateAuthorizedRolesRequestPermissions < Internal::Types::Model
        field :statements, -> { Internal::Types::Array[Whop_sdk::AuthorizedRoles::Types::CreateAuthorizedRolesRequestPermissionsStatementsItem] }, optional: true, nullable: false

        field :system_role, -> { Whop_sdk::AuthorizedRoles::Types::CreateAuthorizedRolesRequestPermissionsSystemRole }, optional: true, nullable: false
      end
    end
  end
end
