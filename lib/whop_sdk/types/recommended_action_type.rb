# frozen_string_literal: true

module Whop_sdk
  module Types
    module RecommendedActionType
      extend Whop_sdk::Internal::Types::Enum

      CREATE_MESSAGE_AUTOMATION = "create_message_automation"
      CREATE_EMAIL_AUTOMATION = "create_email_automation"
      SEND_MESSAGE_BLAST = "send_message_blast"
      SEND_EMAIL_BLAST = "send_email_blast"
      OPTIMIZE_MESSAGE_AUTOMATION = "optimize_message_automation"
      OPTIMIZE_EMAIL_AUTOMATION = "optimize_email_automation"
      RECOVER_FAILED_RENEWALS = "recover_failed_renewals"
      CONVERT_TRIALS = "convert_trials"
      SAVE_CANCELLING_MEMBERS = "save_cancelling_members"
      CROSS_SELL_AFTER_FIRST_PURCHASE = "cross_sell_after_first_purchase"
      NURTURE_CAPTURED_LEADS = "nurture_captured_leads"
      WELCOME_NEW_MEMBERS = "welcome_new_members"
      ENCOURAGE_LESSON_PROGRESS = "encourage_lesson_progress"
      FOLLOW_UP_REFUNDS = "follow_up_refunds"
      RESPOND_TO_DISPUTES = "respond_to_disputes"
      ACKNOWLEDGE_RESOLUTION_CASES = "acknowledge_resolution_cases"
      FOLLOW_UP_DECIDED_CASES = "follow_up_decided_cases"
      ANNOUNCE_NEW_INVOICES = "announce_new_invoices"
      COLLECT_PAST_DUE_INVOICES = "collect_past_due_invoices"
      THANK_INVOICE_PAYERS = "thank_invoice_payers"
      IMPROVE_LANDING_PAGE = "improve_landing_page"
      FIX_BROKEN_WEBSITE = "fix_broken_website"
      FIX_CONVERSION_TRACKING = "fix_conversion_tracking"
      TRACK_BUYER_INTENT = "track_buyer_intent"
      PRESERVE_AD_ATTRIBUTION = "preserve_ad_attribution"
      IMPROVE_SEO = "improve_seo"
      IMPROVE_SITE_SPEED = "improve_site_speed"
      GENERATE_BLOG_POSTS = "generate_blog_posts"
      CREATE_WEBSITE = "create_website"
      ADD_SEASONAL_CAMPAIGN = "add_seasonal_campaign"
      ADD_ORDER_BUMP = "add_order_bump"
      ADD_LEAD_CAPTURE = "add_lead_capture"
      ADD_COMPETITOR_COMPARISON = "add_competitor_comparison"
      ADD_ANNUAL_PLAN = "add_annual_plan"
      ADD_PAYMENT_PLAN = "add_payment_plan"
      ADD_FREE_TRIAL = "add_free_trial"
      ADD_SOCIAL_PROOF = "add_social_proof"
      OPTIMIZE_CHECKOUT = "optimize_checkout"
      ADD_PAYMENT_METHOD = "add_payment_method"
      MAKE_CHECKOUT_ONBRAND = "make_checkout_onbrand"
      CREATE_AND_LAUNCH_AD_CAMPAIGN = "create_and_launch_ad_campaign"
      REFRESH_AD_CREATIVE = "refresh_ad_creative"
      CHANGE_AD_CONVERSION_EVENT = "change_ad_conversion_event"
    end
  end
end
