# frozen_string_literal: true

module Whop_sdk
  module AppInstallations
    module Types
      # The account's choice of website apps the app's script is allowed to load on. Only a signed-in team member of the
      # account can change it, not the app.
      class UpdateAppInstallationsRequestAppScript < Internal::Types::Model
        field :allowed_app_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end
