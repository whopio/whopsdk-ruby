# frozen_string_literal: true

module Whop_sdk
  module Types
    class DomainPixelAuditFix < Internal::Types::Model
      field :action, -> { Whop_sdk::Types::DomainPixelAuditFixAction }, optional: false, nullable: true

      field :campaign_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :done, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :kinds, -> { Internal::Types::Array[Whop_sdk::Types::DomainPixelAuditFixKindsItem] }, optional: false, nullable: false

      field :last_spend_date, -> { String }, optional: false, nullable: true

      field :recording_id, -> { String }, optional: false, nullable: true

      field :recording_seconds, -> { Integer }, optional: false, nullable: true

      field :selector, -> { String }, optional: false, nullable: true

      field :sentence, -> { String }, optional: false, nullable: false

      field :spend, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :title, -> { String }, optional: false, nullable: false
    end
  end
end
