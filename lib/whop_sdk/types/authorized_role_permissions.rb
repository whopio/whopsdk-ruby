# frozen_string_literal: true

module Whop_sdk
  module Types
    class AuthorizedRolePermissions < Internal::Types::Model
      field :statements, -> { Internal::Types::Array[Whop_sdk::Types::PermissionStatement] }, optional: false, nullable: false

      field :system_role, -> { Whop_sdk::Types::AuthorizedRolePermissionsSystemRole }, optional: false, nullable: true
    end
  end
end
