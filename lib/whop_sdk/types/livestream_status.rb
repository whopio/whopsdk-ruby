# frozen_string_literal: true

module Whop_sdk
  module Types
    module LivestreamStatus
      extend Whop_sdk::Internal::Types::Enum

      SCHEDULED = "scheduled"
      LIVE = "live"
      ENDED = "ended"
    end
  end
end
