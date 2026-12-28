# frozen_string_literal: true

module Whop_sdk
  module Livestreams
    module Types
      module ListLivestreamsRequestStatus
        extend Whop_sdk::Internal::Types::Enum

        SCHEDULED = "scheduled"
        LIVE = "live"
        ENDED = "ended"
      end
    end
  end
end
