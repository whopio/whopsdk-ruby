# frozen_string_literal: true

module Whop_sdk
  module Types
    class AppInstallationWebsiteScript < Internal::Types::Model
      field :all_websites, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :website_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false
    end
  end
end
