# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Preferences
      module Types
        class UpdatePreferencesRequestPosReceiptQrCodesItem < Internal::Types::Model
          field :label, -> { String }, optional: true, nullable: false

          field :type, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestPosReceiptQrCodesItemType }, optional: false, nullable: false

          field :value, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
