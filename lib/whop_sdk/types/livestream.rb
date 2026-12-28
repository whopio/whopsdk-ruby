# frozen_string_literal: true

module Whop_sdk
  module Types
    class Livestream < Internal::Types::Model
      field :bounty_submission_id, -> { String }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false

      field :ended_at, -> { String }, optional: false, nullable: true

      field :experience_id, -> { String }, optional: false, nullable: true

      field :host, -> { Whop_sdk::Types::UserSummary }, optional: false, nullable: true

      field :id, -> { String }, optional: false, nullable: false

      field :live_reactions_enabled, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :opens_at, -> { String }, optional: false, nullable: true

      field :pinned_at, -> { String }, optional: false, nullable: true

      field :recap, -> { Whop_sdk::Types::LivestreamRecap }, optional: true, nullable: false

      field :recording_started_at, -> { String }, optional: false, nullable: true

      field :recording_status, -> { Whop_sdk::Types::LivestreamRecordingStatus }, optional: false, nullable: true

      field :recording_url, -> { String }, optional: false, nullable: true

      field :scheduled_at, -> { String }, optional: false, nullable: true

      field :started_at, -> { String }, optional: false, nullable: true

      field :status, -> { Whop_sdk::Types::LivestreamStatus }, optional: false, nullable: false

      field :thumbnail_url, -> { String }, optional: false, nullable: true

      field :title, -> { String }, optional: false, nullable: false
    end
  end
end
