# frozen_string_literal: true

module Whop_sdk
  module Types
    class PartnerReferralRequestLeadSetupStep < Internal::Types::Model
      field :action, -> { Whop_sdk::Types::PartnerReferralRequestLeadSetupStepAction }, optional: false, nullable: false

      field :status, -> { Whop_sdk::Types::PartnerReferralRequestLeadSetupStepStatus }, optional: false, nullable: false
    end
  end
end
