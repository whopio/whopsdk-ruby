# frozen_string_literal: true

module Whop_sdk
  module Verifications
    module Types
      # How likely review is to accept the answer sent for this item. Present only in the response to an Update
      # Verification request with `quote` set to `true`.
      class RetrieveVerificationsResponseRequestedInformationItemQuote < Internal::Types::Model
        field :approval_likelihood, -> { Whop_sdk::Verifications::Types::RetrieveVerificationsResponseRequestedInformationItemQuoteApprovalLikelihood }, optional: false, nullable: false

        field :description, -> { String }, optional: false, nullable: false
      end
    end
  end
end
