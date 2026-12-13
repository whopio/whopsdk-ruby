# frozen_string_literal: true

module Whop_sdk
  module Types
    class PaymentMethodTypeSessionCardPresentReader < Internal::Types::Model
      field :location_id, -> { String }, optional: false, nullable: false

      field :merchant_name, -> { String }, optional: false, nullable: false

      field :on_behalf_of_account, -> { String }, optional: false, nullable: true

      field :platform, -> { Whop_sdk::Types::PaymentMethodTypeSessionCardPresentReaderPlatform }, optional: false, nullable: false

      field :secret, -> { String }, optional: false, nullable: false
    end
  end
end
