# frozen_string_literal: true

module Whop_sdk
  module Types
    class DomainPixelAuditFixAction < Internal::Types::Model
      field :budget, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :new_conversion_event, -> { String }, optional: false, nullable: true

      field :old_conversion_event, -> { String }, optional: false, nullable: true

      field :type, -> { Whop_sdk::Types::DomainPixelAuditFixActionType }, optional: false, nullable: false
    end
  end
end
