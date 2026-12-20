# frozen_string_literal: true

module Whop_sdk
  module Types
    class AccountDefaultProductTaxCode < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :product_type, -> { Whop_sdk::Types::AccountDefaultProductTaxCodeProductType }, optional: false, nullable: false
    end
  end
end
