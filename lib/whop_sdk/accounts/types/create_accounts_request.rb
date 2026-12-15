# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Types
      class CreateAccountsRequest < Internal::Types::Model
        field :affiliate_code, -> { String }, optional: true, nullable: false

        field :blueprint_id, -> { String }, optional: true, nullable: false

        field :country, -> { String }, optional: true, nullable: false

        field :dispute_fighter_enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :email, -> { String }, optional: true, nullable: false

        field :external_id, -> { String }, optional: true, nullable: false

        field :metadata, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

        field :negative_balance_liability, -> { Whop_sdk::Accounts::Types::CreateAccountsRequestNegativeBalanceLiability }, optional: true, nullable: false

        field :orchestration_enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :reassign_external_id, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :send_customer_emails, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :title, -> { String }, optional: true, nullable: false

        field :verification_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false

        field :website, -> { String }, optional: true, nullable: false
      end
    end
  end
end
