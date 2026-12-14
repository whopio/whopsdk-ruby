# frozen_string_literal: true

module Whop_sdk
  module Types
    class AppInstallationAppScript < Internal::Types::Model
      field :allowed_app_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false
    end
  end
end
