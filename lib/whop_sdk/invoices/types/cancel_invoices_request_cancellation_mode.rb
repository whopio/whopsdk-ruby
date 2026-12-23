# frozen_string_literal: true

module Whop_sdk
  module Invoices
    module Types
      module CancelInvoicesRequestCancellationMode
        extend Whop_sdk::Internal::Types::Enum

        VOID = "void"
        UNCOLLECTIBLE = "uncollectible"
        CLOSE = "close"
      end
    end
  end
end
