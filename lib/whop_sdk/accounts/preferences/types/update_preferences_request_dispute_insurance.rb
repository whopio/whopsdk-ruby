# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Preferences
      module Types
        # The account's dispute insurance. Not available to all accounts yet. Requires the `payment:dispute` scope on
        # your API key.
        class UpdatePreferencesRequestDisputeInsurance < Internal::Types::Model
          field :enrolled, -> { Internal::Types::Boolean }, optional: true, nullable: false
        end
      end
    end
  end
end
