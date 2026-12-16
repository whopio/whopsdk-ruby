# frozen_string_literal: true

module Whop_sdk
  module Types
    # Source of this ledger activity. Platform markup fees use object `platform_fee` and the ledger activity ID.
    # Treasury pay-ins use object `crypto_offramp` and an ID prefixed `cofr_`. With `include_resource=false`, a treasury
    # pay-in's source and a deposit's `bank_deposit_id` can be null.
    class LedgerActivitySource < Internal::Types::Model
      field :account_id, -> { String }, optional: true, nullable: false

      field :amount_float, -> { Integer }, optional: true, nullable: false

      field :bank_deposit_id, -> { String }, optional: true, nullable: false

      field :card_brand, -> { String }, optional: true, nullable: false

      field :chain, -> { String }, optional: true, nullable: false

      field :claim_url, -> { String }, optional: true, nullable: false

      field :created_at, -> { String }, optional: true, nullable: false

      field :created_by_user, -> { Whop_sdk::Types::UserSummary }, optional: true, nullable: false

      field :estimated_arrival, -> { String }, optional: true, nullable: false

      field :fee_amount, -> { Whop_sdk::Types::Money }, optional: true, nullable: false

      field :fee_kind, -> { Whop_sdk::Types::LedgerActivitySourceFeeKind }, optional: true, nullable: false

      field :fee_type, -> { Whop_sdk::Types::LedgerActivitySourceFeeType }, optional: true, nullable: false

      field :from_amount, -> { String }, optional: true, nullable: false

      field :from_currency, -> { String }, optional: true, nullable: false

      field :has_more_payment_ids, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :id, -> { String }, optional: false, nullable: false

      field :notes, -> { String }, optional: true, nullable: false

      field :object, -> { String }, optional: false, nullable: false

      field :payer_name, -> { String }, optional: true, nullable: false

      field :payment_amount, -> { Whop_sdk::Types::Money }, optional: true, nullable: false

      field :payment_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :payment_method_type, -> { String }, optional: true, nullable: false

      field :payment_processor, -> { String }, optional: true, nullable: false

      field :payout_amount, -> { Whop_sdk::Types::Money }, optional: true, nullable: false

      field :payout_destination, -> { Whop_sdk::Types::LedgerActivitySourcePayoutDestination }, optional: true, nullable: false

      field :payout_token_nickname, -> { String }, optional: true, nullable: false

      field :reason, -> { String }, optional: true, nullable: false

      field :risk_review_hold, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :sender_address, -> { String }, optional: true, nullable: false

      field :status, -> { String }, optional: true, nullable: false

      field :title, -> { String }, optional: true, nullable: false

      field :to_amount, -> { String }, optional: true, nullable: false

      field :to_currency, -> { String }, optional: true, nullable: false

      field :trace_code, -> { String }, optional: true, nullable: false

      field :tx_hash, -> { String }, optional: true, nullable: false
    end
  end
end
