# frozen_string_literal: true

module Whop_sdk
  module Types
    # The software that the actor used.
    class EventInputClient < Internal::Types::Model
      field :type, -> { Whop_sdk::Types::EventInputClientType }, optional: true, nullable: false

      field :version, -> { String }, optional: true, nullable: false
    end
  end
end
