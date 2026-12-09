# frozen_string_literal: true

module Whop_sdk
  module Types
    module ImportStatus
      extend Whop_sdk::Internal::Types::Enum

      PREVIEWING = "previewing"
      READY = "ready"
      RUNNING = "running"
      COMPLETED = "completed"
      FAILED = "failed"
    end
  end
end
