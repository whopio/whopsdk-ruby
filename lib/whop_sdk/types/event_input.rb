# frozen_string_literal: true

module Whop_sdk
  module Types
    # One event: an actor did something, and the event says what it means.
    class EventInput < Internal::Types::Model
      field :account_id, -> { String }, optional: false, nullable: false

      field :actor, -> { Whop_sdk::Types::EventInputActor }, optional: true, nullable: false

      field :address, -> { Whop_sdk::Types::EventInputAddress }, optional: true, nullable: false

      field :applied_sample_rate, -> { Integer }, optional: true, nullable: false

      field :client, -> { Whop_sdk::Types::EventInputClient }, optional: true, nullable: false

      field :deduplication_key, -> { String }, optional: true, nullable: false

      field :device, -> { Whop_sdk::Types::EventInputDevice }, optional: true, nullable: false

      field :duration_ms, -> { Integer }, optional: true, nullable: false

      field :error, -> { Whop_sdk::Types::EventInputError }, optional: true, nullable: false

      field :items, -> { Internal::Types::Array[Whop_sdk::Types::EventInputItemsItem] }, optional: true, nullable: false

      field :metadata, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :network, -> { Whop_sdk::Types::EventInputNetwork }, optional: true, nullable: false

      field :occurred_at, -> { String }, optional: true, nullable: false

      field :outcome, -> { Whop_sdk::Types::EventInputOutcome }, optional: true, nullable: false

      field :page, -> { Whop_sdk::Types::EventInputPage }, optional: true, nullable: false

      field :performance, -> { Whop_sdk::Types::EventInputPerformance }, optional: true, nullable: false

      field :sent_at, -> { String }, optional: true, nullable: false

      field :source, -> { Whop_sdk::Types::EventInputSource }, optional: true, nullable: false

      field :subject, -> { Whop_sdk::Types::EventInputSubject }, optional: true, nullable: false

      field :target_element, -> { Whop_sdk::Types::EventInputTargetElement }, optional: true, nullable: false

      field :text, -> { String }, optional: true, nullable: false

      field :type, -> { Whop_sdk::Types::EventInputType }, optional: false, nullable: false

      field :value, -> { Whop_sdk::Types::EventInputValue }, optional: true, nullable: false
    end
  end
end
