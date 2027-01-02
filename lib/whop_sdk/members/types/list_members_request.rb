# frozen_string_literal: true

module Whop_sdk
  module Members
    module Types
      class ListMembersRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: true, nullable: false

        field :access_level, -> { Whop_sdk::Members::Types::ListMembersRequestAccessLevel }, optional: true, nullable: false

        field :status, -> { Whop_sdk::Members::Types::ListMembersRequestStatus }, optional: true, nullable: false

        field :user_ids, -> { String }, optional: true, nullable: false

        field :countries, -> { String }, optional: true, nullable: false

        field :states, -> { String }, optional: true, nullable: false

        field :cities, -> { String }, optional: true, nullable: false

        field :time_zone, -> { String }, optional: true, nullable: false

        field :locale, -> { String }, optional: true, nullable: false

        field :usd_total_spent, -> { Integer }, optional: true, nullable: false

        field :usd_total_spent_min, -> { Integer }, optional: true, nullable: false

        field :usd_total_spent_max, -> { Integer }, optional: true, nullable: false

        field :most_recent_actions, -> { Whop_sdk::Members::Types::ListMembersRequestMostRecentActionsItem }, optional: true, nullable: false

        field :invoice_statuses, -> { Whop_sdk::Members::Types::ListMembersRequestInvoiceStatusesItem }, optional: true, nullable: false

        field :membership_status, -> { Whop_sdk::Members::Types::ListMembersRequestMembershipStatus }, optional: true, nullable: false

        field :product_ids, -> { String }, optional: true, nullable: false

        field :variant_ids, -> { String }, optional: true, nullable: false

        field :promo_code_ids, -> { String }, optional: true, nullable: false

        field :affiliate_id, -> { String }, optional: true, nullable: false

        field :buyer_account_ids, -> { String }, optional: true, nullable: false

        field :metadata, -> { String }, optional: true, nullable: false

        field :support_status, -> { Whop_sdk::Members::Types::ListMembersRequestSupportStatus }, optional: true, nullable: false

        field :banned, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :query, -> { String }, optional: true, nullable: false

        field :created_after, -> { String }, optional: true, nullable: false

        field :created_before, -> { String }, optional: true, nullable: false

        field :order, -> { Whop_sdk::Members::Types::ListMembersRequestOrder }, optional: true, nullable: false

        field :direction, -> { Whop_sdk::Members::Types::ListMembersRequestDirection }, optional: true, nullable: false

        field :first, -> { Integer }, optional: true, nullable: false

        field :after, -> { String }, optional: true, nullable: false

        field :last, -> { Integer }, optional: true, nullable: false

        field :before, -> { String }, optional: true, nullable: false

        field :include_total_count, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
