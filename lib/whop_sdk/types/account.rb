# frozen_string_literal: true

module Whop_sdk
  module Types
    class Account < Internal::Types::Model
      field :ads_spend_usd, -> { Integer }, optional: false, nullable: true

      field :average_review_rating, -> { Integer }, optional: false, nullable: false

      field :balances, -> { Internal::Types::Array[Whop_sdk::Types::AccountBalanceToken] }, optional: false, nullable: false

      field :banner_image_url, -> { String }, optional: false, nullable: true

      field :business_address, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: true

      field :business_name, -> { String }, optional: false, nullable: true

      field :business_type, -> { String }, optional: false, nullable: true

      field :can_transfer_pending_balance_to_children, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :cancellation_policy, -> { Whop_sdk::Types::File }, optional: false, nullable: true

      field :capabilities, -> { Whop_sdk::Types::AccountCapabilities }, optional: false, nullable: true

      field :card_present_readiness, -> { Internal::Types::Array[Whop_sdk::Types::AccountCardPresentReadiness] }, optional: false, nullable: true

      field :cards, -> { Whop_sdk::Types::AccountCards }, optional: false, nullable: true

      field :collect_vat_id, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :company_formation, -> { Whop_sdk::Types::AccountCompanyFormation }, optional: false, nullable: false

      field :country, -> { String }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false

      field :customers_l30d, -> { Integer }, optional: false, nullable: true

      field :deleted_at, -> { String }, optional: false, nullable: true

      field :description, -> { String }, optional: false, nullable: true

      field :dispute_fighter_enabled, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :dispute_rate, -> { Integer }, optional: false, nullable: true

      field :economic_intelligence, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :email, -> { String }, optional: false, nullable: true

      field :eula, -> { Whop_sdk::Types::File }, optional: false, nullable: true

      field :external_id, -> { String }, optional: false, nullable: true

      field :financing, -> { Whop_sdk::Types::AccountFinancing }, optional: false, nullable: true

      field :funds_release_at, -> { String }, optional: false, nullable: true

      field :home_preferences, -> { Internal::Types::Array[Whop_sdk::Types::AccountHomePreferencesItem] }, optional: false, nullable: false

      field :id, -> { String }, optional: false, nullable: false

      field :industry_type, -> { String }, optional: false, nullable: true

      field :invoice_prefix, -> { String }, optional: false, nullable: true

      field :level, -> { Whop_sdk::Types::AccountLevel }, optional: false, nullable: true

      field :logo_url, -> { String }, optional: false, nullable: true

      field :merchant_of_record, -> { Whop_sdk::Types::AccountMerchantOfRecord }, optional: false, nullable: true

      field :metadata, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: false

      field :negative_balance_liability, -> { Whop_sdk::Types::AccountNegativeBalanceLiability }, optional: false, nullable: true

      field :onboarding_type, -> { Whop_sdk::Types::AccountOnboardingType }, optional: false, nullable: true

      field :opengraph_image_url, -> { String }, optional: false, nullable: true

      field :opengraph_image_variant, -> { Whop_sdk::Types::AccountOpengraphImageVariant }, optional: false, nullable: true

      field :orchestration_enabled, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :other_business_description, -> { String }, optional: false, nullable: true

      field :other_industry_description, -> { String }, optional: false, nullable: true

      field :owner, -> { Whop_sdk::Types::UserSummary }, optional: false, nullable: false

      field :parent_account, -> { Whop_sdk::Types::AccountParent }, optional: false, nullable: true

      field :partner, -> { Whop_sdk::Types::AccountPartner }, optional: true, nullable: false

      field :payment_controls, -> { Whop_sdk::Types::AccountPaymentControls }, optional: false, nullable: true

      field :payment_method_configuration, -> { Whop_sdk::Types::CheckoutSessionPaymentMethodConfiguration }, optional: false, nullable: true

      field :platform_credits, -> { Internal::Types::Array[Whop_sdk::Types::Money] }, optional: false, nullable: false

      field :privacy_policy, -> { Whop_sdk::Types::File }, optional: false, nullable: true

      field :product_tax_code, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: true

      field :published_reviews_count, -> { Integer }, optional: false, nullable: false

      field :recommended_actions, -> { Internal::Types::Array[Whop_sdk::Types::AccountRecommendedAction] }, optional: false, nullable: true

      field :reports, -> { Whop_sdk::Types::TeamReports }, optional: true, nullable: false

      field :require2fa, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "require_2fa"

      field :required_actions, -> { Internal::Types::Array[Whop_sdk::Types::AccountRequiredAction] }, optional: false, nullable: true

      field :return_policy, -> { Whop_sdk::Types::File }, optional: false, nullable: true

      field :rewards, -> { Internal::Types::Array[Whop_sdk::Types::AccountPartnerReward] }, optional: true, nullable: false

      field :route, -> { String }, optional: false, nullable: false

      field :send_customer_emails, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :shipping_policy, -> { Whop_sdk::Types::File }, optional: false, nullable: true

      field :show_joined_whops, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :show_reviews_dtc, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :show_user_directory, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :social_links, -> { Internal::Types::Array[Whop_sdk::Types::AccountSocialLink] }, optional: false, nullable: false

      field :statement_descriptor, -> { String }, optional: false, nullable: true

      field :status, -> { String }, optional: false, nullable: true

      field :status_reason, -> { String }, optional: false, nullable: true

      field :store_page_config, -> { Whop_sdk::Types::AccountStorePageConfig }, optional: false, nullable: false

      field :target_audience, -> { String }, optional: false, nullable: true

      field :tax_collection_enabled_states, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :tax_identifiers, -> { Internal::Types::Array[Whop_sdk::Types::AccountTaxIdentifier] }, optional: false, nullable: false

      field :tax_remitted_by, -> { Whop_sdk::Types::AccountTaxRemittedBy }, optional: false, nullable: true

      field :tax_type, -> { Whop_sdk::Types::AccountTaxType }, optional: false, nullable: true

      field :terms_of_service, -> { Whop_sdk::Types::File }, optional: false, nullable: true

      field :three_ds_level, -> { Whop_sdk::Types::AccountThreeDsLevel }, optional: false, nullable: true

      field :title, -> { String }, optional: false, nullable: false

      field :total_earned_usd, -> { Integer }, optional: false, nullable: true

      field :total_usd, -> { String }, optional: false, nullable: true

      field :trading, -> { Whop_sdk::Types::TradingAccount }, optional: false, nullable: true

      field :use_logo_as_opengraph_image_fallback, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :verification, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: false

      field :volume_l30d_usd, -> { Integer }, optional: false, nullable: true

      field :volume_usd, -> { Integer }, optional: false, nullable: true

      field :wallet, -> { Whop_sdk::Types::AccountWallet }, optional: false, nullable: true

      field :website, -> { String }, optional: false, nullable: true

      field :whop_partner_enabled_at, -> { String }, optional: true, nullable: false
    end
  end
end
