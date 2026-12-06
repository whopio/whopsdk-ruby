# frozen_string_literal: true

module Whop_sdk
  module Automations
    module Types
      class UpdateAutomationsRequestTriggerFilterValue < Internal::Types::Model
        extend Whop_sdk::Internal::Types::Union

        member -> { String }

        member -> { Integer }

        member -> { Internal::Types::Boolean }

        member -> { Internal::Types::Array[Whop_sdk::Automations::Types::UpdateAutomationsRequestTriggerFilterValueThreeItem] }
      end
    end
  end
end
