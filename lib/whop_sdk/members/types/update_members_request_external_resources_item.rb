# frozen_string_literal: true

module Whop_sdk
  module Members
    module Types
      class UpdateMembersRequestExternalResourcesItem < Internal::Types::Model
        field :external_account_id, -> { String }, optional: false, nullable: false

        field :external_id, -> { String }, optional: false, nullable: false

        field :type, -> { Whop_sdk::Members::Types::UpdateMembersRequestExternalResourcesItemType }, optional: false, nullable: false
      end
    end
  end
end
