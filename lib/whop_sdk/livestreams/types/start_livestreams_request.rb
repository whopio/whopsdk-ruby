# frozen_string_literal: true

module Whop_sdk
  module Livestreams
    module Types
      class StartLivestreamsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :notify_members, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
