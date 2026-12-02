# frozen_string_literal: true

module Whop_sdk
  module Types
    class PosReceiptLogo < Internal::Types::Model
      field :file_id, -> { String }, optional: false, nullable: true

      field :file_url, -> { String }, optional: false, nullable: true

      field :size, -> { Whop_sdk::Types::PosReceiptLogoSize }, optional: false, nullable: false

      field :style, -> { Whop_sdk::Types::PosReceiptLogoStyle }, optional: false, nullable: false
    end
  end
end
