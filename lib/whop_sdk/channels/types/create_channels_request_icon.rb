# frozen_string_literal: true

module Whop_sdk
  module Channels
    module Types
      # Image file for a new community channel or a private channel with at least two participant IDs. Group icons: up
      # to 5 MB. Also sets its experience logo, if any.
      class CreateChannelsRequestIcon < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
