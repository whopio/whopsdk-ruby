# frozen_string_literal: true

module Whop_sdk
  module Memberships
    module Types
      class ChangeVariantMembershipsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :proration_behavior, -> { Whop_sdk::Memberships::Types::ChangeVariantMembershipsRequestProrationBehavior }, optional: true, nullable: false

        field :variant_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
