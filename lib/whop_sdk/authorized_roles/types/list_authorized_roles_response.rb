# frozen_string_literal: true

module Whop_sdk
  module AuthorizedRoles
    module Types
      class ListAuthorizedRolesResponse < Internal::Types::Model
        field :data, -> { Internal::Types::Array[Whop_sdk::Types::AuthorizedRole] }, optional: false, nullable: false

        field :page_info, -> { Whop_sdk::AuthorizedRoles::Types::ListAuthorizedRolesResponsePageInfo }, optional: false, nullable: false
      end
    end
  end
end
