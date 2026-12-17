# frozen_string_literal: true

module Whop_sdk
  module Memberships
    module Types
      class CreateMembershipsRequest < Internal::Types::Model
        field :user_id, -> { String }, optional: false, nullable: false

        field :variant_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
