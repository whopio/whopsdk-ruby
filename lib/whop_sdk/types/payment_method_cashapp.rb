# frozen_string_literal: true

module Whop_sdk
  module Types
    class PaymentMethodCashapp < Internal::Types::Model
      field :buyer_id, -> { String }, optional: false, nullable: true

      field :cashtag, -> { String }, optional: false, nullable: true
    end
  end
end
