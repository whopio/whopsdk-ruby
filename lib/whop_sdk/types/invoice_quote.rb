# frozen_string_literal: true

module Whop_sdk
  module Types
    class InvoiceQuote < Internal::Types::Model
      field :accepted_at, -> { String }, optional: false, nullable: true

      field :amount_paid, -> { Whop_sdk::Types::Money }, optional: false, nullable: false

      field :amount_remaining, -> { Whop_sdk::Types::Money }, optional: false, nullable: false

      field :deposit_amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :deposit_percentage, -> { Integer }, optional: false, nullable: true

      field :invoice_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :payment_url, -> { String }, optional: false, nullable: true

      field :sent_at, -> { String }, optional: false, nullable: false

      field :signature_url, -> { String }, optional: false, nullable: true

      field :signer_email, -> { String }, optional: false, nullable: true

      field :signer_name, -> { String }, optional: false, nullable: true
    end
  end
end
