# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Preferences
      module Types
        # How the account pays for handwritten cards, replaced as a whole.
        class UpdatePreferencesRequestHandwrittenCardsPaymentMethod < Internal::Types::Model
          field :id, -> { String }, optional: true, nullable: false

          field :type, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestHandwrittenCardsPaymentMethodType }, optional: false, nullable: false
        end
      end
    end
  end
end
