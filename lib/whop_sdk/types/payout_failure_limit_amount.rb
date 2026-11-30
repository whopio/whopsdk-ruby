# frozen_string_literal: true

module Whop_sdk
  module Types
    class PayoutFailureLimitAmount < Internal::Types::Model
      field :amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: false
    end
  end
end
