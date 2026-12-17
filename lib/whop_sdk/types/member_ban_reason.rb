# frozen_string_literal: true

module Whop_sdk
  module Types
    module MemberBanReason
      extend Whop_sdk::Internal::Types::Enum

      SPAMMING = "spamming"
      HARASSMENT = "harassment"
      BOTTING_CONTENT_REWARDS = "botting_content_rewards"
      BOTTING_NEGATIVE_REVIEWS = "botting_negative_reviews"
      OTHER = "other"
      CONTROL_CENTER_BLOCKED_COUNTRY = "control_center_blocked_country"
    end
  end
end
