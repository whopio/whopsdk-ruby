# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Preferences
      module Types
        class UpdatePreferencesRequest < Internal::Types::Model
          field :account_id, -> { String }, optional: false, nullable: false

          field :ads_certifications, -> { Internal::Types::Hash[String, Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestAdsCertificationsValue] }, optional: true, nullable: false

          field :ads_payment_methods, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestAdsPaymentMethods }, optional: true, nullable: false

          field :ads_reporting_currency, -> { String }, optional: true, nullable: false

          field :ads_scheduling_timezone, -> { String }, optional: true, nullable: false

          field :ads_triple_whale_integration, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestAdsTripleWhaleIntegration }, optional: true, nullable: false

          field :affiliate_program, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestAffiliateProgram }, optional: true, nullable: false

          field :allow_disabled_card_brands_on_rebills, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :apple_iap_fee_payer, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestAppleIapFeePayer }, optional: true, nullable: false

          field :cancellation_emails, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :card_application_image, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestCardApplicationImage }, optional: true, nullable: false

          field :card_present_enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :card_surcharge, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestCardSurcharge }, optional: true, nullable: false

          field :cards_auto_top_up, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :cards_notifications, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :covers_subaccount_negative_balances, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :customer_tracking, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestCustomerTracking }, optional: true, nullable: false

          field :dispute_alert_auto_refund_threshold_usd, -> { Integer }, optional: true, nullable: false

          field :dispute_fighter_enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :dispute_insurance, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestDisputeInsurance }, optional: true, nullable: false

          field :economic_intelligence_auto_renew, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :economic_intelligence_duration_key, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestEconomicIntelligenceDurationKey }, optional: true, nullable: false

          field :failed_payment_emails, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :feedback_options, -> { Internal::Types::Array[Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestFeedbackOptionsItem] }, optional: true, nullable: false

          field :handwritten_cards_payment_method, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestHandwrittenCardsPaymentMethod }, optional: true, nullable: false

          field :invoice_reminder_emails, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :merchant_of_record, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestMerchantOfRecord }, optional: true, nullable: false

          field :off_session_payment_rules, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :pos_receipt, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestPosReceipt }, optional: true, nullable: false

          field :preferred_settlement_currency, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestPreferredSettlementCurrency }, optional: true, nullable: false

          field :renewal_reminder_emails, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :review_request_emails, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :subaccount_notifications, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :subaccount_team_view_only, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :subscription_failure_behavior, -> { Whop_sdk::Accounts::Preferences::Types::UpdatePreferencesRequestSubscriptionFailureBehavior }, optional: true, nullable: false
        end
      end
    end
  end
end
