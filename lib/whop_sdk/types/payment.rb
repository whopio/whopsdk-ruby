# frozen_string_literal: true

module Whop_sdk
  module Types
    class Payment < Internal::Types::Model
      field :account_id, -> { String }, optional: false, nullable: true

      field :amount_after_fees, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :amount_charged, -> { Whop_sdk::Types::Money }, optional: false, nullable: false

      field :auto_capture_at, -> { String }, optional: false, nullable: true

      field :auto_refunded, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :billing_address, -> { Whop_sdk::Types::PaymentAddress }, optional: false, nullable: true

      field :billing_reason, -> { Whop_sdk::Types::BillingReasons }, optional: false, nullable: true

      field :capture_expires_at, -> { String }, optional: false, nullable: true

      field :checkout_configuration_id, -> { String }, optional: false, nullable: true

      field :checkout_origin, -> { String }, optional: false, nullable: true

      field :checkout_session_id, -> { String }, optional: false, nullable: true

      field :checkout_surface, -> { Whop_sdk::Types::PaymentCheckoutSurface }, optional: false, nullable: true

      field :client_secret, -> { String }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false

      field :currency, -> { Whop_sdk::Types::Currencies }, optional: false, nullable: false

      field :customer_email, -> { String }, optional: false, nullable: true

      field :customer_phone, -> { String }, optional: false, nullable: true

      field :decline_code, -> { Whop_sdk::Types::PaymentDeclineCodes }, optional: false, nullable: true

      field :dispute_alerted_at, -> { String }, optional: false, nullable: true

      field :dispute_created_at, -> { String }, optional: false, nullable: true

      field :failure_message, -> { String }, optional: false, nullable: true

      field :financing_installments_count, -> { Integer }, optional: false, nullable: true

      field :financing_max_qualified_amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :holds, -> { Internal::Types::Array[Whop_sdk::Types::PaymentHold] }, optional: false, nullable: false

      field :id, -> { String }, optional: false, nullable: false

      field :insured, -> { Internal::Types::Boolean }, optional: false, nullable: true

      field :ip_address, -> { String }, optional: false, nullable: true

      field :last_payment_attempt_at, -> { String }, optional: false, nullable: true

      field :line_items, -> { Internal::Types::Array[Whop_sdk::Types::ReceiptLineItem] }, optional: false, nullable: false

      field :member_id, -> { String }, optional: false, nullable: true

      field :membership_id, -> { String }, optional: false, nullable: true

      field :metadata, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: true

      field :missing_tracking, -> { Internal::Types::Boolean }, optional: false, nullable: true

      field :needs_tracking, -> { Internal::Types::Boolean }, optional: false, nullable: true

      field :next_payment_attempt_at, -> { String }, optional: false, nullable: true

      field :paid_at, -> { String }, optional: false, nullable: true

      field :payment_instrument, -> { Whop_sdk::Types::PaymentInstrument }, optional: false, nullable: true

      field :payment_method_details, -> { Whop_sdk::Types::PaymentPaymentMethodDetails }, optional: true, nullable: false

      field :payment_method_id, -> { String }, optional: false, nullable: true

      field :payment_method_type, -> { Whop_sdk::Types::PaymentMethodTypes }, optional: false, nullable: true

      field :payment_rule_matches, -> { Internal::Types::Array[Whop_sdk::Types::PaymentRuleMatch] }, optional: false, nullable: false

      field :payments_failed, -> { Integer }, optional: false, nullable: false

      field :presentment_refunded_amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :presentment_total, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :product_id, -> { String }, optional: false, nullable: true

      field :promo_code_id, -> { String }, optional: false, nullable: true

      field :quote_id, -> { String }, optional: false, nullable: true

      field :recovery_url, -> { String }, optional: false, nullable: true

      field :refundable, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :refunded_amount, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :refunded_at, -> { String }, optional: false, nullable: true

      field :resolution_center_ineligible_reason, -> { Whop_sdk::Types::PaymentResolutionCenterIneligibleReason }, optional: false, nullable: true

      field :response_due_at, -> { String }, optional: false, nullable: true

      field :retryable, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :risk_analysis, -> { Whop_sdk::Types::PaymentRiskAnalysis }, optional: true, nullable: false

      field :risk_score, -> { Integer }, optional: false, nullable: true

      field :risk_signals, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: true

      field :settlement_time_at, -> { String }, optional: false, nullable: true

      field :shipment_id, -> { String }, optional: false, nullable: true

      field :shipping_address, -> { Whop_sdk::Types::PaymentAddress }, optional: false, nullable: true

      field :statement_descriptor, -> { String }, optional: false, nullable: true

      field :status, -> { Whop_sdk::Types::ReceiptStatus }, optional: false, nullable: false

      field :substatus, -> { Whop_sdk::Types::FriendlyReceiptStatus }, optional: false, nullable: false

      field :subtotal, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :surcharge, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :tax, -> { Whop_sdk::Types::PaymentTax }, optional: false, nullable: false

      field :three_ds_verified, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :total, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :updated_at, -> { String }, optional: false, nullable: false

      field :usd_total, -> { Whop_sdk::Types::Money }, optional: false, nullable: true

      field :user, -> { Whop_sdk::Types::UserSummary }, optional: false, nullable: true

      field :user_agent, -> { String }, optional: false, nullable: true

      field :variant_id, -> { String }, optional: false, nullable: true

      field :verification_checks, -> { Whop_sdk::Types::PaymentVerificationChecks }, optional: false, nullable: true

      field :voidable, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :wuid, -> { String }, optional: false, nullable: true
    end
  end
end
