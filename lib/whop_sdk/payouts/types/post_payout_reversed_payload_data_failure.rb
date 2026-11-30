# frozen_string_literal: true

module Whop_sdk
  module Payouts
    module Types
      # Why the payout ended without paying, or why it reversed after settlement. Present on failed, canceled, denied,
      # and reversed payouts; `null` otherwise.
      class PostPayoutReversedPayloadDataFailure < Internal::Types::Model
        field :code, -> { String }, optional: false, nullable: true

        field :funds_returned_at, -> { String }, optional: false, nullable: true

        field :limit, -> { Whop_sdk::Types::PayoutFailureLimit }, optional: false, nullable: true

        field :message, -> { String }, optional: false, nullable: true

        field :next_step, -> { Whop_sdk::Payouts::Types::PostPayoutReversedPayloadDataFailureNextStep }, optional: false, nullable: true
      end
    end
  end
end
