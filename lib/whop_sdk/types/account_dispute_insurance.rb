# frozen_string_literal: true

module Whop_sdk
  module Types
    class AccountDisputeInsurance < Internal::Types::Model
      field :enrolled, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :status, -> { Whop_sdk::Types::AccountDisputeInsuranceStatus }, optional: false, nullable: true
    end
  end
end
