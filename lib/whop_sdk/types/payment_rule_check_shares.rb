# frozen_string_literal: true

module Whop_sdk
  module Types
    class PaymentRuleCheckShares < Internal::Types::Model
      field :avs, -> { Whop_sdk::Types::PaymentRuleCheckShare }, optional: false, nullable: false

      field :cvv, -> { Whop_sdk::Types::PaymentRuleCheckShare }, optional: false, nullable: false
    end
  end
end
