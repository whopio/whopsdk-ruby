# frozen_string_literal: true

module Whop_sdk
  module Types
    class AccountTax < Internal::Types::Model
      field :collect_buyer_tax_id, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :collection_enabled_states, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :default_product_tax_code, -> { Whop_sdk::Types::AccountDefaultProductTaxCode }, optional: false, nullable: true

      field :identifiers, -> { Internal::Types::Array[Whop_sdk::Types::AccountTaxRegistration] }, optional: false, nullable: false

      field :price_behavior, -> { Whop_sdk::Types::AccountTaxPriceBehavior }, optional: false, nullable: true

      field :remitted_by, -> { Whop_sdk::Types::AccountTaxRemittedBy }, optional: false, nullable: true

      field :vat_registration_status, -> { Whop_sdk::Types::AccountTaxVatRegistrationStatus }, optional: false, nullable: true
    end
  end
end
