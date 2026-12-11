# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      module PostAdUpdatedPayloadDataStatus
        extend Whop_sdk::Internal::Types::Enum

        ACTIVE = "active"
        PAUSED = "paused"
        IN_REVIEW = "in_review"
        REJECTED = "rejected"
        PENDING_APPROVAL = "pending_approval"
        DECLINED = "declined"
      end
    end
  end
end
