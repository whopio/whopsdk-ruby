# frozen_string_literal: true

module Whop_sdk
  module Types
    class PaymentInstrumentCrypto < Internal::Types::Model
      field :deposit_address, -> { String }, optional: false, nullable: true

      field :network, -> { String }, optional: false, nullable: true

      field :sender_address, -> { String }, optional: false, nullable: true

      field :token, -> { String }, optional: false, nullable: true

      field :token_amount, -> { String }, optional: false, nullable: true

      field :transaction_hash, -> { String }, optional: false, nullable: true
    end
  end
end
