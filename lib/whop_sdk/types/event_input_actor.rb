# frozen_string_literal: true

module Whop_sdk
  module Types
    # The person who did the act, and what you know about them.
    class EventInputActor < Internal::Types::Model
      field :anonymous_id, -> { String }, optional: true, nullable: false

      field :email, -> { String }, optional: true, nullable: false

      field :first_name, -> { String }, optional: true, nullable: false

      field :gender, -> { Whop_sdk::Types::EventInputActorGender }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :identifiers, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false

      field :last_name, -> { String }, optional: true, nullable: false

      field :phone, -> { String }, optional: true, nullable: false

      field :session_id, -> { String }, optional: true, nullable: false
    end
  end
end
