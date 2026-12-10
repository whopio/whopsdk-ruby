# frozen_string_literal: true

module Whop_sdk
  module Types
    # Why the act failed, or the error that the client saw. Send it with the `failure` outcome, or on a `log` event
    # named `error`.
    class EventInputError < Internal::Types::Model
      field :code, -> { String }, optional: false, nullable: false

      field :is_handled, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :message, -> { String }, optional: true, nullable: false

      field :stack_trace, -> { String }, optional: true, nullable: false

      field :type, -> { String }, optional: true, nullable: false
    end
  end
end
