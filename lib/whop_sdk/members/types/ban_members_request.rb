# frozen_string_literal: true

module Whop_sdk
  module Members
    module Types
      class BanMembersRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :custom_reason, -> { String }, optional: true, nullable: false

        field :delete_posts, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :product_id, -> { String }, optional: true, nullable: false

        field :reason, -> { Whop_sdk::Members::Types::BanMembersRequestReason }, optional: true, nullable: false
      end
    end
  end
end
