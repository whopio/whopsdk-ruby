# frozen_string_literal: true

module Whop_sdk
  module AutomationSteps
    module Types
      module CreateAutomationStepsRequestActionType
        extend Whop_sdk::Internal::Types::Enum

        WAIT = "wait"
        EMAIL = "email"
        MESSAGE = "message"
        HANDWRITTEN_CARD = "handwritten_card"
        LOGIC_BRANCH = "logic_branch"
      end
    end
  end
end
