# frozen_string_literal: true

module Whop_sdk
  module Types
    class MemberLastActivityEvent < Internal::Types::Model
      field :event_name, -> { Whop_sdk::Types::MemberLastActivityEventEventName }, optional: false, nullable: false

      field :id, -> { String }, optional: false, nullable: false
    end
  end
end
