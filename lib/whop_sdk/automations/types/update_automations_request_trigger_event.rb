# frozen_string_literal: true

module Whop_sdk
  module Automations
    module Types
      module UpdateAutomationsRequestTriggerEvent
        extend Whop_sdk::Internal::Types::Enum

        PAYMENT_SUCCEEDED = "payment.succeeded"
        PAYMENT_FAILED = "payment.failed"
        MEMBERSHIP_ACTIVATED = "membership.activated"
        MEMBERSHIP_TRIAL_ENDING_SOON = "membership.trial_ending_soon"
        MEMBERSHIP_CANCEL_AT_PERIOD_END_CHANGED = "membership.cancel_at_period_end_changed"
        MEMBER_CREATED = "member.created"
        INVOICE_CREATED = "invoice.created"
        INVOICE_PAID = "invoice.paid"
        INVOICE_PAST_DUE = "invoice.past_due"
        REFUND_CREATED = "refund.created"
        DISPUTE_CREATED = "dispute.created"
        RESOLUTION_CENTER_CASE_CREATED = "resolution_center_case.created"
        RESOLUTION_CENTER_CASE_DECIDED = "resolution_center_case.decided"
        COURSE_LESSON_INTERACTION_COMPLETED = "course_lesson_interaction.completed"
        EVENTS_CREATED = "events.created"
        SHIPMENT_CREATED = "shipment.created"
        SHIPMENT_UPDATED = "shipment.updated"
      end
    end
  end
end
