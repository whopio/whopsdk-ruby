# frozen_string_literal: true

module Whop_sdk
  module Types
    class DomainPixelAudit < Internal::Types::Model
      field :checked_at, -> { String }, optional: false, nullable: false

      field :fix_prompt, -> { String }, optional: false, nullable: true

      field :fixes, -> { Internal::Types::Array[Whop_sdk::Types::DomainPixelAuditFix] }, optional: false, nullable: false

      field :headline, -> { String }, optional: false, nullable: true

      field :next_check_at, -> { String }, optional: false, nullable: true

      field :pages_checked, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :recordings, -> { Internal::Types::Array[Whop_sdk::Types::DomainPixelAuditRecording] }, optional: false, nullable: false

      field :status, -> { Whop_sdk::Types::DomainPixelAuditStatus }, optional: false, nullable: false

      field :verdict, -> { Whop_sdk::Types::DomainPixelAuditVerdict }, optional: false, nullable: false

      field :whop_website_id, -> { String }, optional: false, nullable: true
    end
  end
end
