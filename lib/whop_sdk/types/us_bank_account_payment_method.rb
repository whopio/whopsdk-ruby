# frozen_string_literal: true

module Whop_sdk
  module Types
    class UsBankAccountPaymentMethod < Internal::Types::Model
      field :created_at, -> { String }, optional: false, nullable: false

      field :icons, -> { Whop_sdk::Types::PaymentMethodIcons }, optional: false, nullable: false

      field :id, -> { String }, optional: false, nullable: false

      field :payment_method_type, -> { Whop_sdk::Types::PaymentMethodTypes }, optional: false, nullable: false

      field :us_bank_account, -> { Whop_sdk::Types::PaymentMethodUsBankAccount }, optional: false, nullable: false
    end
  end
end
