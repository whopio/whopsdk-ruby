# frozen_string_literal: true

module Whop_sdk
  module Types
    class AccountTaxValidation < Internal::Types::Model
      field :reason, -> { Whop_sdk::Types::AccountTaxValidationReason }, optional: false, nullable: true

      field :status, -> { Whop_sdk::Types::AccountTaxValidationStatus }, optional: false, nullable: false
    end
  end
end
