# frozen_string_literal: true

module Whop_sdk
  module Types
    module AutomationStepPreviewActionType
      extend Whop_sdk::Internal::Types::Enum

      EMAIL = "email"
      MESSAGE = "message"
      HANDWRITTEN_CARD = "handwritten_card"
      LOGIC_BRANCH = "logic_branch"
    end
  end
end
