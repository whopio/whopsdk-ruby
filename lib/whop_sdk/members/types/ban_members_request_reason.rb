# frozen_string_literal: true

module Whop_sdk
  module Members
    module Types
      module BanMembersRequestReason
        extend Whop_sdk::Internal::Types::Enum

        SPAMMING = "spamming"
        HARASSMENT = "harassment"
        BOTTING_CONTENT_REWARDS = "botting_content_rewards"
        BOTTING_NEGATIVE_REVIEWS = "botting_negative_reviews"
        OTHER = "other"
      end
    end
  end
end
