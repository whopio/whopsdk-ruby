# frozen_string_literal: true

module Whop_sdk
  module Types
    module DomainPixelAuditVerdict
      extend Whop_sdk::Internal::Types::Enum

      HEALTHY = "healthy"
      ISSUES_FOUND = "issues_found"
      NEEDS_REVIEW = "needs_review"
    end
  end
end
