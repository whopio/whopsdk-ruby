# frozen_string_literal: true

module Whop_sdk
  module AppInstallations
    module Types
      # The account's choice of websites the app adds its script to. Only a signed-in team member of the account can
      # change it, not the app.
      class UpdateAppInstallationsRequestWebsiteScript < Internal::Types::Model
        field :all_websites, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :website_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false
      end
    end
  end
end
