# frozen_string_literal: true

module Whop_sdk
  module Livestreams
    module Types
      class UpdateLivestreamsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :live_reactions_enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :scheduled_at, -> { String }, optional: true, nullable: false

        field :title, -> { String }, optional: true, nullable: false
      end
    end
  end
end
