# frozen_string_literal: true

module Whop_sdk
  module Types
    class PaymentMethodIdeal < Internal::Types::Model
      field :bank, -> { String }, optional: false, nullable: true

      field :bic, -> { String }, optional: false, nullable: true
    end
  end
end
