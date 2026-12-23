# frozen_string_literal: true

module Whop_sdk
  module AuthorizedRoles
    module Types
      module CreateAuthorizedRolesRequestPermissionsSystemRole
        extend Whop_sdk::Internal::Types::Enum

        OWNER = "owner"
        ADMIN = "admin"
        MODERATOR = "moderator"
        SALES_MANAGER = "sales_manager"
        ADVERTISER = "advertiser"
      end
    end
  end
end
