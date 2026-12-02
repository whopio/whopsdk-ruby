# frozen_string_literal: true

module Whop_sdk
  module Partners
    module Businesses
      module Types
        class ListBusinessesRequest < Internal::Types::Model
          field :referring_account_id, -> { String }, optional: true, nullable: false

          field :advance_status, -> { Whop_sdk::Partners::Businesses::Types::ListBusinessesRequestAdvanceStatus }, optional: true, nullable: false

          field :status, -> { Whop_sdk::Partners::Businesses::Types::ListBusinessesRequestStatus }, optional: true, nullable: false

          field :has_earnings, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :counted_in_network_volume, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :first, -> { Integer }, optional: true, nullable: false

          field :after, -> { String }, optional: true, nullable: false

          field :last, -> { Integer }, optional: true, nullable: false

          field :before, -> { String }, optional: true, nullable: false

          field :include_total_count, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :order, -> { Whop_sdk::Partners::Businesses::Types::ListBusinessesRequestOrder }, optional: true, nullable: false

          field :direction, -> { Whop_sdk::Partners::Businesses::Types::ListBusinessesRequestDirection }, optional: true, nullable: false

          field :created_before, -> { String }, optional: true, nullable: false

          field :created_after, -> { String }, optional: true, nullable: false

          field :first_sale_before, -> { String }, optional: true, nullable: false

          field :first_sale_after, -> { String }, optional: true, nullable: false

          field :referred_user_id, -> { String }, optional: true, nullable: false

          field :referred_username, -> { String }, optional: true, nullable: false

          field :tier, -> { Whop_sdk::Partners::Businesses::Types::ListBusinessesRequestTier }, optional: true, nullable: false

          field :business_prefix_query, -> { String }, optional: true, nullable: false

          field :earning_partner_id, -> { String }, optional: true, nullable: false

          field :earning_partner_ids, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
