# frozen_string_literal: true

module Whop_sdk
  module AuthorizedRoles
    module Types
      class UpdateAuthorizedRolesRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :name, -> { String }, optional: true, nullable: false

        field :permissions, -> { Whop_sdk::AuthorizedRoles::Types::UpdateAuthorizedRolesRequestPermissions }, optional: true, nullable: false
      end
    end
  end
end
