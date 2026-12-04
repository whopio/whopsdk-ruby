# frozen_string_literal: true

module Whop_sdk
  module Members
    module Types
      module ListMembersRequestSupportStatus
        extend Whop_sdk::Internal::Types::Enum

        NEEDS_REPLY = "needs_reply"
        RESPONDED = "responded"
        RESOLVED = "resolved"
      end
    end
  end
end
