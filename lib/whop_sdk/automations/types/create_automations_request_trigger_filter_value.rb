# frozen_string_literal: true

module Whop_sdk
  module Automations
    module Types
      class CreateAutomationsRequestTriggerFilterValue < Internal::Types::Model
        extend Whop_sdk::Internal::Types::Union

        member -> { String }

        member -> { Integer }

        member -> { Internal::Types::Boolean }

        member -> { Internal::Types::Array[Whop_sdk::Automations::Types::CreateAutomationsRequestTriggerFilterValueThreeItem] }
      end
    end
  end
end
