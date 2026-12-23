# frozen_string_literal: true

module Whop_sdk
  module AuthorizedRoles
    module Types
      class CreateAuthorizedRolesRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: false, nullable: false

        field :name, -> { String }, optional: false, nullable: false

        field :permissions, -> { Whop_sdk::AuthorizedRoles::Types::CreateAuthorizedRolesRequestPermissions }, optional: false, nullable: false
      end
    end
  end
end
