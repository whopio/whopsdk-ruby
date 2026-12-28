# frozen_string_literal: true

module Whop_sdk
  module Livestreams
    module Types
      class ListLivestreamsRequest < Internal::Types::Model
        field :experience_id, -> { String }, optional: true, nullable: false

        field :pinned, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :recording_statuses, -> { Whop_sdk::Livestreams::Types::ListLivestreamsRequestRecordingStatusesItem }, optional: true, nullable: false

        field :status, -> { Whop_sdk::Livestreams::Types::ListLivestreamsRequestStatus }, optional: true, nullable: false

        field :order, -> { Whop_sdk::Livestreams::Types::ListLivestreamsRequestOrder }, optional: true, nullable: false

        field :direction, -> { Whop_sdk::Livestreams::Types::ListLivestreamsRequestDirection }, optional: true, nullable: false

        field :first, -> { Integer }, optional: true, nullable: false

        field :after, -> { String }, optional: true, nullable: false

        field :last, -> { Integer }, optional: true, nullable: false

        field :before, -> { String }, optional: true, nullable: false

        field :include_total_count, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :recorded, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
