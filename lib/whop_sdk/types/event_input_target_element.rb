# frozen_string_literal: true

module Whop_sdk
  module Types
    # The element of an `impression` or a `click`. Positions and sizes are in logical pixels from the top-left corner of
    # the page content.
    class EventInputTargetElement < Internal::Types::Model
      field :height, -> { Integer }, optional: true, nullable: false

      field :is_interactive, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :key, -> { String }, optional: true, nullable: false

      field :list_index, -> { Integer }, optional: true, nullable: false

      field :pointer_x, -> { Integer }, optional: true, nullable: false

      field :pointer_y, -> { Integer }, optional: true, nullable: false

      field :role, -> { String }, optional: true, nullable: false

      field :tag, -> { String }, optional: true, nullable: false

      field :url, -> { String }, optional: true, nullable: false

      field :width, -> { Integer }, optional: true, nullable: false

      field :x, -> { Integer }, optional: true, nullable: false

      field :y, -> { Integer }, optional: true, nullable: false
    end
  end
end
