# frozen_string_literal: true

module Whop_sdk
  module Types
    # The library that built the event.
    class EventInputSource < Internal::Types::Model
      field :library, -> { String }, optional: true, nullable: false

      field :library_version, -> { String }, optional: true, nullable: false
    end
  end
end
