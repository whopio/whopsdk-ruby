# frozen_string_literal: true

module Whop_sdk
  module Types
    class AudienceHashedFile < Internal::Types::Model
      field :built_at, -> { String }, optional: false, nullable: true

      field :counts_by_country, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: false

      field :format, -> { Whop_sdk::Types::AudienceHashedFileFormat }, optional: false, nullable: false

      field :purpose, -> { Whop_sdk::Types::AudienceHashedFilePurpose }, optional: false, nullable: false

      field :ready, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :row_count, -> { Integer }, optional: false, nullable: false
    end
  end
end
