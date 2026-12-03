# frozen_string_literal: true

module Whop_sdk
  module Types
    class PaymentInstrumentCard < Internal::Types::Model
      field :brand, -> { String }, optional: false, nullable: true

      field :exp_month, -> { Integer }, optional: false, nullable: true

      field :exp_year, -> { Integer }, optional: false, nullable: true

      field :issuer_identification_number, -> { String }, optional: false, nullable: true

      field :issuing_country, -> { String }, optional: false, nullable: true

      field :last4, -> { String }, optional: false, nullable: true

      field :network_transaction_id, -> { String }, optional: false, nullable: true
    end
  end
end
