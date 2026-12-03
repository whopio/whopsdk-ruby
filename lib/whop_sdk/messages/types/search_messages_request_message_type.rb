# frozen_string_literal: true

module Whop_sdk
  module Messages
    module Types
      module SearchMessagesRequestMessageType
        extend Whop_sdk::Internal::Types::Enum

        REGULAR = "regular"
        SYSTEM = "system"
        AUTOMATED = "automated"
      end
    end
  end
end
