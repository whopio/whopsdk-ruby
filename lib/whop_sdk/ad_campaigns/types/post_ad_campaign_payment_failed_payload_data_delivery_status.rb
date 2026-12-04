# frozen_string_literal: true

module Whop_sdk
  module AdCampaigns
    module Types
      module PostAdCampaignPaymentFailedPayloadDataDeliveryStatus
        extend Whop_sdk::Internal::Types::Enum

        PAYMENT_FAILED = "payment_failed"
        REJECTED = "rejected"
        DRAFT = "draft"
        PAUSED = "paused"
        IN_REVIEW = "in_review"
        LEARNING = "learning"
        PROCESSING = "processing"
        REVISE_CONTENT = "revise_content"
        ISSUES = "issues"
        SCHEDULED = "scheduled"
        COMPLETED = "completed"
        OFF_SCHEDULE = "off_schedule"
        ACTIVE = "active"
      end
    end
  end
end
