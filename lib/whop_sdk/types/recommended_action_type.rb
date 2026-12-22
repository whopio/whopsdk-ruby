# frozen_string_literal: true

module Whop_sdk
  module Types
    module RecommendedActionType
      extend Whop_sdk::Internal::Types::Enum

      CREATE_MESSAGE_AUTOMATION = "create_message_automation"
      CREATE_EMAIL_AUTOMATION = "create_email_automation"
      SEND_MESSAGE_BLAST = "send_message_blast"
      SEND_EMAIL_BLAST = "send_email_blast"
      TEST_REVISED_CHAT_AUTOMATION = "test_revised_chat_automation"
      TEST_REVISED_EMAIL_AUTOMATION = "test_revised_email_automation"
      REQUEST_CARD_UPDATE_AFTER_FAILED_RENEWAL = "request_card_update_after_failed_renewal"
      SEND_TRIAL_ENDING_REMINDER = "send_trial_ending_reminder"
      ASK_WHY_SUBSCRIBERS_ARE_CANCELLING = "ask_why_subscribers_are_cancelling"
      SEND_FIRST_PURCHASE_FOLLOW_UP_OFFER = "send_first_purchase_follow_up_offer"
      SEND_NEW_LEADS_PRODUCT_OFFER = "send_new_leads_product_offer"
      WELCOME_NEW_MEMBERS = "welcome_new_members"
      FOLLOW_UP_AFTER_LESSON = "follow_up_after_lesson"
      FOLLOW_UP_REFUNDS = "follow_up_refunds"
      RESPOND_TO_DISPUTES = "respond_to_disputes"
      ACKNOWLEDGE_RESOLUTION_CASES = "acknowledge_resolution_cases"
      FOLLOW_UP_DECIDED_CASES = "follow_up_decided_cases"
      ANNOUNCE_NEW_INVOICES = "announce_new_invoices"
      SEND_OVERDUE_INVOICE_REMINDER = "send_overdue_invoice_reminder"
      THANK_INVOICE_PAYERS = "thank_invoice_payers"
      REVISE_LANDING_PAGE = "revise_landing_page"
      FIX_BROKEN_WEBSITE = "fix_broken_website"
      FIX_CONVERSION_TRACKING = "fix_conversion_tracking"
      TRACK_EARLIER_PURCHASE_STEP = "track_earlier_purchase_step"
      FIX_AD_TRACKING_HANDOFF = "fix_ad_tracking_handoff"
      IMPROVE_SEO = "improve_seo"
      IMPROVE_SITE_SPEED = "improve_site_speed"
      GENERATE_BLOG_POSTS = "generate_blog_posts"
      CREATE_WEBSITE = "create_website"
      ADD_SEASONAL_CAMPAIGN = "add_seasonal_campaign"
      ADD_ORDER_BUMP = "add_order_bump"
      ADD_EMAIL_SIGNUP_FORM = "add_email_signup_form"
      ADD_COMPETITOR_COMPARISON = "add_competitor_comparison"
      ADD_ANNUAL_PLAN = "add_annual_plan"
      ADD_PAYMENT_PLAN = "add_payment_plan"
      ADD_FREE_TRIAL = "add_free_trial"
      SHOW_VERIFIED_REVIEWS = "show_verified_reviews"
      TEST_CHECKOUT_CHANGE = "test_checkout_change"
      ADD_PAYMENT_METHOD = "add_payment_method"
      TEST_BRANDED_CHECKOUT = "test_branded_checkout"
      CREATE_AND_LAUNCH_AD_CAMPAIGN = "create_and_launch_ad_campaign"
      REFRESH_AD_CREATIVE = "refresh_ad_creative"
      CREATE_AD_VARIATION = "create_ad_variation"
      CHANGE_AD_CONVERSION_EVENT = "change_ad_conversion_event"
    end
  end
end
