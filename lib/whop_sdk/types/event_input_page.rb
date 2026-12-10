# frozen_string_literal: true

module Whop_sdk
  module Types
    # The page on the web, or the screen in an app. Sizes are in logical pixels.
    class EventInputPage < Internal::Types::Model
      field :content_height, -> { Integer }, optional: true, nullable: false

      field :content_width, -> { Integer }, optional: true, nullable: false

      field :referrer_url, -> { String }, optional: true, nullable: false

      field :title, -> { String }, optional: true, nullable: false

      field :url, -> { String }, optional: true, nullable: false

      field :url_template, -> { String }, optional: true, nullable: false

      field :viewport_height, -> { Integer }, optional: true, nullable: false

      field :viewport_width, -> { Integer }, optional: true, nullable: false
    end
  end
end
