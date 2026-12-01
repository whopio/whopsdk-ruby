# frozen_string_literal: true

module Whop_sdk
  module Verifications
    module Types
      # How likely review is to accept the answer sent for this item. Present only in the response to an Update
      # Verification request with `prescreen` set to `true`.
      class ListVerificationsResponseDataItemRequestedInformationItemPrescreen < Internal::Types::Model
        field :approval_likelihood, -> { Whop_sdk::Verifications::Types::ListVerificationsResponseDataItemRequestedInformationItemPrescreenApprovalLikelihood }, optional: false, nullable: false

        field :description, -> { String }, optional: false, nullable: false
      end
    end
  end
end
