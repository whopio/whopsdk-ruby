# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Preferences
      module Types
        # Logo printed at the top of the receipt. Its fields merge with the saved logo. Pass `null` to print no logo.
        class UpdatePreferencesRequestPosReceiptLogo < Internal::Types::Model
          field :file_id, -> { String }, optional: true, nullable: false

          field :size, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestPosReceiptLogoSize }, optional: true, nullable: false

          field :style, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestPosReceiptLogoStyle }, optional: true, nullable: false
        end
      end
    end
  end
end
