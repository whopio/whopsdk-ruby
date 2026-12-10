# frozen_string_literal: true

module Whop_sdk
  module Types
    class MembershipCancelDiscount < Internal::Types::Model
      field :code, -> { String }, optional: false, nullable: false

      field :discounted_payments, -> { Integer }, optional: false, nullable: true

      field :discounted_renewal_price, -> { Whop_sdk::Types::Money }, optional: false, nullable: false

      field :percentage, -> { Integer }, optional: false, nullable: true

      field :promo_code_id, -> { String }, optional: false, nullable: false

      field :renewal_price, -> { Whop_sdk::Types::Money }, optional: false, nullable: false
    end
  end
end
