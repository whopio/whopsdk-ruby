# frozen_string_literal: true

module Whop_sdk
  module Types
    class DomainPixelAuditRecording < Internal::Types::Model
      field :duration_seconds, -> { Integer }, optional: false, nullable: false

      field :id, -> { String }, optional: false, nullable: false

      field :url, -> { String }, optional: false, nullable: false
    end
  end
end
