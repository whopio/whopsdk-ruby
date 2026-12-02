# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Preferences
      module Types
        # Receipt that every register of the account's point of sale prints. Requires the `company:manage_checkout`
        # scope on your API key.
        class UpdatePreferencesRequestPosReceipt < Internal::Types::Model
          field :footer_message, -> { String }, optional: true, nullable: false

          field :header_message, -> { String }, optional: true, nullable: false

          field :logo, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestPosReceiptLogo }, optional: true, nullable: false

          field :paper_width, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestPosReceiptPaperWidth }, optional: true, nullable: false

          field :print_after_sales, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :qr_codes, -> { Internal::Types::Array[Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestPosReceiptQrCodesItem] }, optional: true, nullable: false

          field :return_policy, -> { String }, optional: true, nullable: false

          field :show_address, -> { Internal::Types::Boolean }, optional: true, nullable: false
        end
      end
    end
  end
end
