# frozen_string_literal: true

module Whop_sdk
  module Channels
    module Types
      # Image file for community or group private channels. Group icons: up to 5 MB. Sets the experience logo, if any,
      # or the channel icon. `null` restores the app icon for experience-backed channels. Otherwise, `null` clears the
      # channel icon.
      class UpdateChannelsRequestIcon < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
