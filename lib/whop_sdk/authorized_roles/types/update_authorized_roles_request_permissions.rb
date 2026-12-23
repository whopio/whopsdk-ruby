# frozen_string_literal: true

module Whop_sdk
  module AuthorizedRoles
    module Types
      # The role's permissions, replacing its current ones.
      class UpdateAuthorizedRolesRequestPermissions < Internal::Types::Model
        field :statements, -> { Internal::Types::Array[Whop_sdk::AuthorizedRoles::Types::UpdateAuthorizedRolesRequestPermissionsStatementsItem] }, optional: true, nullable: false

        field :system_role, -> { Whop_sdk::AuthorizedRoles::Types::UpdateAuthorizedRolesRequestPermissionsSystemRole }, optional: true, nullable: false
      end
    end
  end
end
