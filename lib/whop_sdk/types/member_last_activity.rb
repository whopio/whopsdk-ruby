# frozen_string_literal: true

module Whop_sdk
  module Types
    # What happened at the member's `last_activity_at`. `type` says which kind it is.
    class MemberLastActivity < Internal::Types::Model
      extend Whop_sdk::Internal::Types::Union

      discriminant :type

      member -> { Whop_sdk::Types::MemberLastActivityEvent }, key: "EVENT"

      member -> { Whop_sdk::Types::MemberLastActivityMessage }, key: "MESSAGE"
    end
  end
end
