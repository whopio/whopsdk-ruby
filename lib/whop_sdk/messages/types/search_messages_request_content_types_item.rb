# frozen_string_literal: true

module Whop_sdk
  module Messages
    module Types
      module SearchMessagesRequestContentTypesItem
        extend Whop_sdk::Internal::Types::Enum

        IMAGE = "image"
        VIDEO = "video"
        AUDIO = "audio"
        FILE = "file"
        POLL = "poll"
        LINK = "link"
        EMBED = "embed"
      end
    end
  end
end
