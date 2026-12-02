# frozen_string_literal: true

module Whop_sdk
  module Types
    class PosReceiptPreferences < Internal::Types::Model
      field :footer_message, -> { String }, optional: false, nullable: false

      field :header_message, -> { String }, optional: false, nullable: false

      field :logo, -> { Whop_sdk::Types::PosReceiptLogo }, optional: false, nullable: true

      field :paper_width, -> { Whop_sdk::Types::PosReceiptPreferencesPaperWidth }, optional: false, nullable: true

      field :print_after_sales, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :qr_codes, -> { Internal::Types::Array[Whop_sdk::Types::PosReceiptQrCode] }, optional: false, nullable: false

      field :return_policy, -> { String }, optional: false, nullable: false

      field :show_address, -> { Internal::Types::Boolean }, optional: false, nullable: false
    end
  end
end
