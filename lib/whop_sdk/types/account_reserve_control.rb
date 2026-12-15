# frozen_string_literal: true

module Whop_sdk
  module Types
    class AccountReserveControl < Internal::Types::Model
      field :amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :hold_period_days, -> { Integer }, optional: false, nullable: false

      field :percentage, -> { Integer }, optional: false, nullable: true

      field :set_by, -> { Whop_sdk::Types::AccountReserveControlSetBy }, optional: false, nullable: false
    end
  end
end
