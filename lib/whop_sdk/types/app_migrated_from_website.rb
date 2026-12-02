# frozen_string_literal: true

module Whop_sdk
  module Types
    class AppMigratedFromWebsite < Internal::Types::Model
      field :load_ms, -> { Integer }, optional: false, nullable: true

      field :source_load_ms, -> { Integer }, optional: false, nullable: true

      field :source_url, -> { String }, optional: false, nullable: false

      field :status, -> { Whop_sdk::Types::AppMigratedFromWebsiteStatus }, optional: false, nullable: false
    end
  end
end
