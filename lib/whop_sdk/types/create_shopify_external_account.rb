# frozen_string_literal: true

module Whop_sdk
  module Types
    # Connects the account's Shopify store with the client ID and secret of an app the merchant created for their own
    # store, so Whop can read its Shopify Payments history. The app needs the `read_shopify_payments_accounts`,
    # `read_shopify_payments_payouts` and `read_shopify_payments_disputes` scopes; `read_orders` is optional and lets
    # Whop leave out disputes on test orders. Requires the `payout:account:update` scope instead of
    # `social_account:create`.
    class CreateShopifyExternalAccount < Internal::Types::Model
      field :account_id, -> { String }, optional: true, nullable: false

      field :client_id, -> { String }, optional: false, nullable: false

      field :client_secret, -> { String }, optional: false, nullable: false

      field :store_url, -> { String }, optional: false, nullable: false
    end
  end
end
