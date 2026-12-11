# frozen_string_literal: true

module Whop_sdk
  module Types
    class LatestMembershipVariantChange < Internal::Types::Model
      field :created_at, -> { String }, optional: false, nullable: false

      field :payment_id, -> { String }, optional: false, nullable: false

      field :status, -> { Whop_sdk::Types::LatestMembershipVariantChangeStatus }, optional: false, nullable: false

      field :variant_id, -> { String }, optional: false, nullable: false
    end
  end
end
