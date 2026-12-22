# frozen_string_literal: true

module Whop_sdk
  module Types
    class PaymentRuleCheckShare < Internal::Types::Model
      field :count, -> { Integer }, optional: false, nullable: false

      field :unavailable_count, -> { Integer }, optional: false, nullable: false

      field :unavailable_share, -> { Integer }, optional: false, nullable: true
    end
  end
end
