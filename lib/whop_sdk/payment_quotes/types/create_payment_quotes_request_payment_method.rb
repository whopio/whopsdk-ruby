# frozen_string_literal: true

module Whop_sdk
  module PaymentQuotes
    module Types
      # Prices the purchase as an in-person sale. Send `{ "type": "card_present" }` to quote what a `card_present`
      # payment charges: tax is calculated at the account's business address, and `discount` and `line_items[].discount`
      # are taken off before tax. A `card_present` payment then charges the quote with `quote_id`. An in-person quote
      # takes no `address`, `shipping_address`, `tax_ids`, `ip_address`, `presentment_currency` or
      # `presentment_country`.
      class CreatePaymentQuotesRequestPaymentMethod < Internal::Types::Model
        field :type, -> { Whop_sdk::PaymentQuotes::Types::CreatePaymentQuotesRequestPaymentMethodType }, optional: false, nullable: false
      end
    end
  end
end
