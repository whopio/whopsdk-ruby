# frozen_string_literal: true

module Whop_sdk
  module Invoices
    module Types
      class CancelInvoicesRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :cancellation_mode, -> { Whop_sdk::Invoices::Types::CancelInvoicesRequestCancellationMode }, optional: false, nullable: false
      end
    end
  end
end
