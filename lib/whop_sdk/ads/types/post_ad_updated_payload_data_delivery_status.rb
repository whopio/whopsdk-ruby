# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      module PostAdUpdatedPayloadDataDeliveryStatus
        extend Whop_sdk::Internal::Types::Enum

        REJECTED = "rejected"
        IN_REVIEW = "in_review"
        DRAFT = "draft"
        PAUSED = "paused"
        PROCESSING = "processing"
        REVISE_CONTENT = "revise_content"
        ISSUES = "issues"
        SCHEDULED = "scheduled"
        COMPLETED = "completed"
        OFF_SCHEDULE = "off_schedule"
        LEARNING = "learning"
        ACTIVE = "active"
        PENDING_APPROVAL = "pending_approval"
        DECLINED = "declined"
      end
    end
  end
end
