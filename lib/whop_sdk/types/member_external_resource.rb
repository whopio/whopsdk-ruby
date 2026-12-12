# frozen_string_literal: true

module Whop_sdk
  module Types
    class MemberExternalResource < Internal::Types::Model
      field :external_account_id, -> { String }, optional: false, nullable: false

      field :external_id, -> { String }, optional: false, nullable: false

      field :linked_by_user_id, -> { String }, optional: false, nullable: true

      field :name, -> { String }, optional: false, nullable: true

      field :type, -> { Whop_sdk::Types::MemberExternalResourceType }, optional: false, nullable: false
    end
  end
end
