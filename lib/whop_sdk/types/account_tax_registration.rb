# frozen_string_literal: true

module Whop_sdk
  module Types
    class AccountTaxRegistration < Internal::Types::Model
      field :country, -> { String }, optional: false, nullable: true

      field :id, -> { String }, optional: false, nullable: false

      field :last4, -> { String }, optional: false, nullable: false

      field :type, -> { Whop_sdk::Types::AccountTaxRegistrationType }, optional: false, nullable: false

      field :validation, -> { Whop_sdk::Types::AccountTaxValidation }, optional: false, nullable: false

      field :value, -> { String }, optional: false, nullable: true
    end
  end
end
