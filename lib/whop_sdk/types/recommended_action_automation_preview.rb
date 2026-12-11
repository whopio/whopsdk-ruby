# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionAutomationPreview < Internal::Types::Model
      field :automation_id, -> { String }, optional: false, nullable: false

      field :trigger_event, -> { Whop_sdk::Types::RecommendedActionAutomationPreviewTriggerEvent }, optional: false, nullable: true
    end
  end
end
