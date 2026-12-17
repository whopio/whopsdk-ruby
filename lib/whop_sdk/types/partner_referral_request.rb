# frozen_string_literal: true

module Whop_sdk
  module Types
    class PartnerReferralRequest < Internal::Types::Model
      field :account, -> { Whop_sdk::Types::StorefrontAccount }, optional: false, nullable: true

      field :authorized_user_id, -> { String }, optional: false, nullable: true

      field :code, -> { String }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false

      field :expires_at, -> { String }, optional: false, nullable: true

      field :id, -> { String }, optional: false, nullable: false

      field :lead, -> { Whop_sdk::Types::PartnerReferralRequestLead }, optional: false, nullable: true

      field :max_redemptions, -> { Integer }, optional: false, nullable: true

      field :member_id, -> { String }, optional: false, nullable: true

      field :message, -> { String }, optional: false, nullable: true

      field :name, -> { String }, optional: false, nullable: true

      field :partner, -> { Whop_sdk::Types::UserSummary }, optional: false, nullable: false

      field :referring_account, -> { Whop_sdk::Types::AccountSummary }, optional: false, nullable: true

      field :request_type, -> { Whop_sdk::Types::PartnerReferralRequestRequestType }, optional: false, nullable: false

      field :rewards, -> { Internal::Types::Array[Whop_sdk::Types::PartnerReferralReward] }, optional: false, nullable: false

      field :status, -> { Whop_sdk::Types::PartnerReferralRequestStatus }, optional: false, nullable: true

      field :status_reason, -> { Whop_sdk::Types::PartnerReferralRequestStatusReason }, optional: false, nullable: true

      field :updated_at, -> { String }, optional: false, nullable: false

      field :user, -> { Whop_sdk::Types::UserSummary }, optional: false, nullable: true
    end
  end
end
