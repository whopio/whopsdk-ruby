# frozen_string_literal: true

module Whop_sdk
  module AuthorizedRoles
    module Types
      class ListAuthorizedRolesRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: true, nullable: false

        field :first, -> { Integer }, optional: true, nullable: false

        field :after, -> { String }, optional: true, nullable: false

        field :last, -> { Integer }, optional: true, nullable: false

        field :before, -> { String }, optional: true, nullable: false
      end
    end
  end
end
