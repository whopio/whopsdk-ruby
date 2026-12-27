# frozen_string_literal: true

module Whop_sdk
  class Client
    # @param token [String, WhopSDK::Helpers::Oidc::TokenProvider]
    # @param base_url [String, nil]
    # @param environment [Hash[Symbol, String], nil]
    # @param api_version_date [String, nil]
    # @param idempotency_key [String, nil]
    # @param max_retries [Integer]
    #
    # @return [void]
    def initialize(token:, base_url: nil, environment: Whop_sdk::Environment::PRODUCTION, api_version_date: "2026-12-23", idempotency_key: nil, max_retries: 2)
      @base_url = base_url
      @environment = environment

      headers = {
        "X-Fern-Language" => "Ruby",
        Authorization: "Bearer #{token}",
        "Api-Version-Date" => api_version_date.to_s
      }
      headers["Idempotency-Key"] = idempotency_key.to_s unless idempotency_key.nil?
      auth_provider = WhopSDK::Helpers::Oidc.auth_provider(token, base_url || environment&.dig(:api))
      headers.delete(:Authorization) if auth_provider
      @raw_client = Whop_sdk::Internal::Http::RawClient.new(
        auth_provider: auth_provider,
        base_url: base_url || environment&.dig(:api),
        headers: headers,
        overridable_headers: %w[Api-Version-Date Idempotency-Key],
        max_retries: max_retries
      )
    end

    # @return [Whop_sdk::AccessTokens::Client]
    def access_tokens
      @access_tokens ||= Whop_sdk::AccessTokens::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::AccountLinks::Client]
    def account_links
      @account_links ||= Whop_sdk::AccountLinks::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Accounts::Client]
    def accounts
      @accounts ||= Whop_sdk::Accounts::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::AdCampaigns::Client]
    def ad_campaigns
      @ad_campaigns ||= Whop_sdk::AdCampaigns::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::AdGroups::Client]
    def ad_groups
      @ad_groups ||= Whop_sdk::AdGroups::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Ads::Client]
    def ads
      @ads ||= Whop_sdk::Ads::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::AdPixels::Client]
    def ad_pixels
      @ad_pixels ||= Whop_sdk::AdPixels::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Affiliates::Client]
    def affiliates
      @affiliates ||= Whop_sdk::Affiliates::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::AiChatMessages::Client]
    def ai_chat_messages
      @ai_chat_messages ||= Whop_sdk::AiChatMessages::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::AiChats::Client]
    def ai_chats
      @ai_chats ||= Whop_sdk::AiChats::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::APIKeys::Client]
    def api_keys
      @api_keys ||= Whop_sdk::APIKeys::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::APILogs::Client]
    def api_logs
      @api_logs ||= Whop_sdk::APILogs::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::AppBuilds::Client]
    def app_builds
      @app_builds ||= Whop_sdk::AppBuilds::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::AppInstallations::Client]
    def app_installations
      @app_installations ||= Whop_sdk::AppInstallations::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Apps::Client]
    def apps
      @apps ||= Whop_sdk::Apps::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Articles::Client]
    def articles
      @articles ||= Whop_sdk::Articles::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Audiences::Client]
    def audiences
      @audiences ||= Whop_sdk::Audiences::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::AuthorizedRoles::Client]
    def authorized_roles
      @authorized_roles ||= Whop_sdk::AuthorizedRoles::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::AuthorizedUsers::Client]
    def authorized_users
      @authorized_users ||= Whop_sdk::AuthorizedUsers::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::AutomationEnrollments::Client]
    def automation_enrollments
      @automation_enrollments ||= Whop_sdk::AutomationEnrollments::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::AutomationSteps::Client]
    def automation_steps
      @automation_steps ||= Whop_sdk::AutomationSteps::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Automations::Client]
    def automations
      @automations ||= Whop_sdk::Automations::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Bounties::Client]
    def bounties
      @bounties ||= Whop_sdk::Bounties::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::BountySubmissions::Client]
    def bounty_submissions
      @bounty_submissions ||= Whop_sdk::BountySubmissions::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::CardTransactions::Client]
    def card_transactions
      @card_transactions ||= Whop_sdk::CardTransactions::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Cards::Client]
    def cards
      @cards ||= Whop_sdk::Cards::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::CashbackRules::Client]
    def cashback_rules
      @cashback_rules ||= Whop_sdk::CashbackRules::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::ChannelMembers::Client]
    def channel_members
      @channel_members ||= Whop_sdk::ChannelMembers::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Channels::Client]
    def channels
      @channels ||= Whop_sdk::Channels::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::CheckoutConfigurations::Client]
    def checkout_configurations
      @checkout_configurations ||= Whop_sdk::CheckoutConfigurations::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::ClaimLinks::Client]
    def claim_links
      @claim_links ||= Whop_sdk::ClaimLinks::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::CompanyTokenTransactions::Client]
    def company_token_transactions
      @company_token_transactions ||= Whop_sdk::CompanyTokenTransactions::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::ConfirmationTokens::Client]
    def confirmation_tokens
      @confirmation_tokens ||= Whop_sdk::ConfirmationTokens::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::CourseChapters::Client]
    def course_chapters
      @course_chapters ||= Whop_sdk::CourseChapters::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::CourseLessonInteractions::Client]
    def course_lesson_interactions
      @course_lesson_interactions ||= Whop_sdk::CourseLessonInteractions::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::CourseLessons::Client]
    def course_lessons
      @course_lessons ||= Whop_sdk::CourseLessons::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::CourseStudents::Client]
    def course_students
      @course_students ||= Whop_sdk::CourseStudents::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Courses::Client]
    def courses
      @courses ||= Whop_sdk::Courses::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Deposits::Client]
    def deposits
      @deposits ||= Whop_sdk::Deposits::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::DisputeAlerts::Client]
    def dispute_alerts
      @dispute_alerts ||= Whop_sdk::DisputeAlerts::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Disputes::Client]
    def disputes
      @disputes ||= Whop_sdk::Disputes::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Domains::Client]
    def domains
      @domains ||= Whop_sdk::Domains::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::EconomicIntelligence::Client]
    def economic_intelligence
      @economic_intelligence ||= Whop_sdk::EconomicIntelligence::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::EmailAddresses::Client]
    def email_addresses
      @email_addresses ||= Whop_sdk::EmailAddresses::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Events::Client]
    def events
      @events ||= Whop_sdk::Events::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Experiences::Client]
    def experiences
      @experiences ||= Whop_sdk::Experiences::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Experiments::Client]
    def experiments
      @experiments ||= Whop_sdk::Experiments::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Exports::Client]
    def exports
      @exports ||= Whop_sdk::Exports::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::ExternalAccounts::Client]
    def external_accounts
      @external_accounts ||= Whop_sdk::ExternalAccounts::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::FeeMarkups::Client]
    def fee_markups
      @fee_markups ||= Whop_sdk::FeeMarkups::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::FeedbackSubmissions::Client]
    def feedback_submissions
      @feedback_submissions ||= Whop_sdk::FeedbackSubmissions::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Files::Client]
    def files
      @files ||= Whop_sdk::Files::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::FinancialActivity::Client]
    def financial_activity
      @financial_activity ||= Whop_sdk::FinancialActivity::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::FinancialReports::Client]
    def financial_reports
      @financial_reports ||= Whop_sdk::FinancialReports::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::FinancingApplications::Client]
    def financing_applications
      @financing_applications ||= Whop_sdk::FinancingApplications::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::ForumPosts::Client]
    def forum_posts
      @forum_posts ||= Whop_sdk::ForumPosts::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Forums::Client]
    def forums
      @forums ||= Whop_sdk::Forums::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::IdentityProfiles::Client]
    def identity_profiles
      @identity_profiles ||= Whop_sdk::IdentityProfiles::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Imports::Client]
    def imports
      @imports ||= Whop_sdk::Imports::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Invoices::Client]
    def invoices
      @invoices ||= Whop_sdk::Invoices::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::LedgerAccounts::Client]
    def ledger_accounts
      @ledger_accounts ||= Whop_sdk::LedgerAccounts::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Livestreams::Client]
    def livestreams
      @livestreams ||= Whop_sdk::Livestreams::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::MailingAddresses::Client]
    def mailing_addresses
      @mailing_addresses ||= Whop_sdk::MailingAddresses::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Media::Client]
    def media
      @media ||= Whop_sdk::Media::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Members::Client]
    def members
      @members ||= Whop_sdk::Members::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Memberships::Client]
    def memberships
      @memberships ||= Whop_sdk::Memberships::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Messages::Client]
    def messages
      @messages ||= Whop_sdk::Messages::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Notifications::Client]
    def notifications
      @notifications ||= Whop_sdk::Notifications::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::PartnerReferralRequests::Client]
    def partner_referral_requests
      @partner_referral_requests ||= Whop_sdk::PartnerReferralRequests::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Partners::Client]
    def partners
      @partners ||= Whop_sdk::Partners::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::PaymentMethodDomains::Client]
    def payment_method_domains
      @payment_method_domains ||= Whop_sdk::PaymentMethodDomains::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::PaymentMethodTypes::Client]
    def payment_method_types
      @payment_method_types ||= Whop_sdk::PaymentMethodTypes::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::PaymentMethods::Client]
    def payment_methods
      @payment_methods ||= Whop_sdk::PaymentMethods::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::PaymentQuotes::Client]
    def payment_quotes
      @payment_quotes ||= Whop_sdk::PaymentQuotes::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::PaymentRules::Client]
    def payment_rules
      @payment_rules ||= Whop_sdk::PaymentRules::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Payments::Client]
    def payments
      @payments ||= Whop_sdk::Payments::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::PayoutAccounts::Client]
    def payout_accounts
      @payout_accounts ||= Whop_sdk::PayoutAccounts::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::PayoutMethods::Client]
    def payout_methods
      @payout_methods ||= Whop_sdk::PayoutMethods::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Payouts::Client]
    def payouts
      @payouts ||= Whop_sdk::Payouts::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::People::Client]
    def people
      @people ||= Whop_sdk::People::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Permissions::Client]
    def permissions
      @permissions ||= Whop_sdk::Permissions::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Plans::Client]
    def plans
      @plans ||= Whop_sdk::Plans::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::ProductAffiliates::Client]
    def product_affiliates
      @product_affiliates ||= Whop_sdk::ProductAffiliates::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Products::Client]
    def products
      @products ||= Whop_sdk::Products::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::PromoCodes::Client]
    def promo_codes
      @promo_codes ||= Whop_sdk::PromoCodes::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Reactions::Client]
    def reactions
      @reactions ||= Whop_sdk::Reactions::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::RecommendedActions::Client]
    def recommended_actions
      @recommended_actions ||= Whop_sdk::RecommendedActions::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Refunds::Client]
    def refunds
      @refunds ||= Whop_sdk::Refunds::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::ResolutionCenterCases::Client]
    def resolution_center_cases
      @resolution_center_cases ||= Whop_sdk::ResolutionCenterCases::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::ReviewReports::Client]
    def review_reports
      @review_reports ||= Whop_sdk::ReviewReports::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Reviews::Client]
    def reviews
      @reviews ||= Whop_sdk::Reviews::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Search::Client]
    def search
      @search ||= Whop_sdk::Search::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::SetupIntents::Client]
    def setup_intents
      @setup_intents ||= Whop_sdk::SetupIntents::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Shipments::Client]
    def shipments
      @shipments ||= Whop_sdk::Shipments::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::SocialAccounts::Client]
    def social_accounts
      @social_accounts ||= Whop_sdk::SocialAccounts::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Stats::Client]
    def stats
      @stats ||= Whop_sdk::Stats::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::SuspensionAppeals::Client]
    def suspension_appeals
      @suspension_appeals ||= Whop_sdk::SuspensionAppeals::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Swaps::Client]
    def swaps
      @swaps ||= Whop_sdk::Swaps::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::TeamMembers::Client]
    def team_members
      @team_members ||= Whop_sdk::TeamMembers::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Trades::Client]
    def trades
      @trades ||= Whop_sdk::Trades::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Transfers::Client]
    def transfers
      @transfers ||= Whop_sdk::Transfers::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Users::Client]
    def users
      @users ||= Whop_sdk::Users::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Variants::Client]
    def variants
      @variants ||= Whop_sdk::Variants::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Verifications::Client]
    def verifications
      @verifications ||= Whop_sdk::Verifications::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::WaitlistEntries::Client]
    def waitlist_entries
      @waitlist_entries ||= Whop_sdk::WaitlistEntries::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end

    # @return [Whop_sdk::Webhooks::Client]
    def webhooks
      @webhooks ||= Whop_sdk::Webhooks::Client.new(client: @raw_client, base_url: @base_url, environment: @environment)
    end
  end
end
