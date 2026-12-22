# frozen_string_literal: true

module Whop_sdk
  module Types
    class AudienceHashedFileDownload < Internal::Types::Model
      field :counts_by_country, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: false

      field :expires_at, -> { String }, optional: false, nullable: false

      field :filename, -> { String }, optional: false, nullable: false

      field :format, -> { Whop_sdk::Types::AudienceHashedFileDownloadFormat }, optional: false, nullable: false

      field :purpose, -> { Whop_sdk::Types::AudienceHashedFileDownloadPurpose }, optional: false, nullable: false

      field :row_count, -> { Integer }, optional: false, nullable: false

      field :url, -> { String }, optional: false, nullable: false
    end
  end
end
