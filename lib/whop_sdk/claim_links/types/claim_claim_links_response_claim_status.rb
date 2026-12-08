# frozen_string_literal: true

module Whop_sdk
  module ClaimLinks
    module Types
      module ClaimClaimLinksResponseClaimStatus
        extend Whop_sdk::Internal::Types::Enum

        SUCCEEDED = "succeeded"
        PENDING = "pending"
        IN_REVIEW = "in_review"
      end
    end
  end
end
