# frozen_string_literal: true

module Whop_sdk
  module Memberships
    module Types
      class UpdateMembershipsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :billing_period_days, -> { Integer }, optional: true, nullable: false

        field :cancel_at_period_end, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :cancels_at, -> { String }, optional: true, nullable: false

        field :current_period_end, -> { String }, optional: true, nullable: false

        field :metadata, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

        field :payment_method_id, -> { String }, optional: true, nullable: false

        field :renewal_price, -> { Integer }, optional: true, nullable: false

        field :scheduled_variant_id, -> { String }, optional: true, nullable: false
      end
    end
  end
end
