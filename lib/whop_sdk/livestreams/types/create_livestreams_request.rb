# frozen_string_literal: true

module Whop_sdk
  module Livestreams
    module Types
      class CreateLivestreamsRequest < Internal::Types::Model
        field :experience_id, -> { String }, optional: false, nullable: false

        field :notify_members, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :scheduled_at, -> { String }, optional: true, nullable: false

        field :title, -> { String }, optional: false, nullable: false
      end
    end
  end
end
