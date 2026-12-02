# frozen_string_literal: true

module Whop_sdk
  module Invoices
    module Types
      # The quote's deposit. Only with `send_as` set to `quote`. Left out or `null`, a quote sent again keeps its
      # deposit.
      class SendInvoicesRequestQuote < Internal::Types::Model
        field :deposit_amount, -> { Integer }, optional: true, nullable: false

        field :deposit_percentage, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
