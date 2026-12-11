# frozen_string_literal: true

module Whop_sdk
  module Types
    module AutomationStepPreviewOutcome
      extend Whop_sdk::Internal::Types::Enum

      SENT = "sent"
      SKIPPED = "skipped"
      EXITED = "exited"
      BRANCHED = "branched"
    end
  end
end
