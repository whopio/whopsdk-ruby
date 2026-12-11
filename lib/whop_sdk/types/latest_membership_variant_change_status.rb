# frozen_string_literal: true

module Whop_sdk
  module Types
    module LatestMembershipVariantChangeStatus
      extend Whop_sdk::Internal::Types::Enum

      PENDING = "pending"
      APPLIED = "applied"
      FAILED = "failed"
      REFUND_PROCESSING = "refund_processing"
      REFUND_FAILED = "refund_failed"
      REFUNDED = "refunded"
    end
  end
end
