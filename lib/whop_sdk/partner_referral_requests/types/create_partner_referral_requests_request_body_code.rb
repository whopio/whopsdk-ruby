# frozen_string_literal: true

module Whop_sdk
  module PartnerReferralRequests
    module Types
      # Create your own referral link with an optional name, custom code and redemption limit. Send none of them to get
      # your oldest saved link instead. That is the link for the selected team membership, or your personal link when
      # `authorized_user_id` is omitted. When no saved link exists, a link with a random code is created.
      class CreatePartnerReferralRequestsRequestBodyCode < Internal::Types::Model
        field :authorized_user_id, -> { String }, optional: true, nullable: false

        field :code, -> { String }, optional: true, nullable: false

        field :max_redemptions, -> { Integer }, optional: true, nullable: false

        field :member_id, -> { String }, optional: true, nullable: false

        field :name, -> { String }, optional: true, nullable: false

        field :partner_id, -> { String }, optional: true, nullable: false

        field :request_type, -> { Whop_sdk::PartnerReferralRequests::Types::CreatePartnerReferralRequestsRequestBodyCodeRequestType }, optional: false, nullable: false
      end
    end
  end
end
