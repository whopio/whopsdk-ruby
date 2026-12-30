# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Preferences
      module Types
        class RetrievePreferencesResponse < Internal::Types::Model
          field :ads_agreement, -> { Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponseAdsAgreement }, optional: false, nullable: false

          field :ads_certifications, -> { Internal::Types::Array[Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponseAdsCertificationsItem] }, optional: false, nullable: false

          field :ads_payment_methods, -> { Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponseAdsPaymentMethods }, optional: false, nullable: true

          field :ads_reporting_currency, -> { String }, optional: false, nullable: false

          field :ads_scheduling_timezone, -> { String }, optional: false, nullable: false

          field :ads_triple_whale_integration, -> { Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponseAdsTripleWhaleIntegration }, optional: false, nullable: false

          field :affiliate_program, -> { Whop_sdk::Types::AccountAffiliateProgram }, optional: false, nullable: false

          field :allow_disabled_card_brands_on_rebills, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :apple_iap_fee_payer, -> { Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponseAppleIapFeePayer }, optional: false, nullable: false

          field :cancellation_emails, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :card_application_image_account_id, -> { String }, optional: false, nullable: true

          field :card_application_image_url, -> { String }, optional: false, nullable: true

          field :card_present_enabled, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :card_surcharge, -> { Whop_sdk::Types::CardSurchargePreferences }, optional: false, nullable: false

          field :cards_auto_top_up, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :cards_notifications, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :covers_subaccount_negative_balances, -> { Internal::Types::Boolean }, optional: false, nullable: true

          field :customer_tracking, -> { Whop_sdk::Types::CustomerTrackingPreferences }, optional: false, nullable: true

          field :dispute_alert_auto_refund_locked, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :dispute_alert_auto_refund_minimum_usd, -> { Integer }, optional: false, nullable: false

          field :dispute_alert_auto_refund_threshold_usd, -> { Integer }, optional: false, nullable: false

          field :dispute_fighter_enabled, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :dispute_insurance, -> { Whop_sdk::Types::AccountDisputeInsurance }, optional: false, nullable: true

          field :economic_intelligence, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :economic_intelligence_auto_renew, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :economic_intelligence_ends_at, -> { String }, optional: false, nullable: true

          field :economic_intelligence_fee_percentage, -> { Integer }, optional: false, nullable: true

          field :economic_intelligence_first_renewal_at, -> { String }, optional: false, nullable: true

          field :economic_intelligence_offers, -> { Internal::Types::Array[Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponseEconomicIntelligenceOffersItem] }, optional: false, nullable: false

          field :economic_intelligence_previous_period, -> { Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponseEconomicIntelligencePreviousPeriod }, optional: false, nullable: true

          field :failed_payment_emails, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :feedback_options, -> { Internal::Types::Array[Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponseFeedbackOptionsItem] }, optional: false, nullable: false

          field :handwritten_cards_payment_method, -> { Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponseHandwrittenCardsPaymentMethod }, optional: false, nullable: true

          field :invoice_reminder_emails, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :merchant_of_record, -> { Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponseMerchantOfRecord }, optional: false, nullable: true

          field :off_session_payment_rules, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :pos_receipt, -> { Whop_sdk::Types::PosReceiptPreferences }, optional: false, nullable: false

          field :preferred_settlement_currency, -> { Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponsePreferredSettlementCurrency }, optional: false, nullable: true

          field :preferred_settlement_currency_changeable_at, -> { String }, optional: false, nullable: true

          field :renewal_reminder_emails, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :review_request_emails, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :subaccount_notifications, -> { Internal::Types::Boolean }, optional: false, nullable: true

          field :subaccount_team_view_only, -> { Internal::Types::Boolean }, optional: false, nullable: true

          field :subscription_failure_behavior, -> { Whop_sdk::Accounts::Preferences::Types::RetrievePreferencesResponseSubscriptionFailureBehavior }, optional: false, nullable: false
        end
      end
    end
  end
end
