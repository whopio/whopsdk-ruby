# frozen_string_literal: true

module Whop_sdk
  module Types
    # The device that ran the client.
    class EventInputDevice < Internal::Types::Model
      field :hardware_concurrency, -> { Integer }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :locale, -> { String }, optional: true, nullable: false

      field :location, -> { Whop_sdk::Types::EventInputDeviceLocation }, optional: true, nullable: false

      field :memory_gb, -> { Integer }, optional: true, nullable: false

      field :model, -> { String }, optional: true, nullable: false

      field :os, -> { String }, optional: true, nullable: false

      field :os_version, -> { String }, optional: true, nullable: false

      field :screen_height, -> { Integer }, optional: true, nullable: false

      field :screen_width, -> { Integer }, optional: true, nullable: false

      field :timezone, -> { String }, optional: true, nullable: false

      field :user_agent, -> { String }, optional: true, nullable: false
    end
  end
end
