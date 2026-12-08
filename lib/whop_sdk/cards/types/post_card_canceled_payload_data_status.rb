# frozen_string_literal: true

module Whop_sdk
  module Cards
    module Types
      module PostCardCanceledPayloadDataStatus
        extend Whop_sdk::Internal::Types::Enum

        ACTIVE = "active"
        FROZEN = "frozen"
        CANCELED = "canceled"
        INVITED = "invited"
        PENDING = "pending"
        MANUAL_REVIEW = "manual_review"
        DENIED = "denied"
      end
    end
  end
end
