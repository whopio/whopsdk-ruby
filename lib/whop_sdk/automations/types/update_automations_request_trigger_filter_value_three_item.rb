# frozen_string_literal: true

module Whop_sdk
  module Automations
    module Types
      class UpdateAutomationsRequestTriggerFilterValueThreeItem < Internal::Types::Model
        extend Whop_sdk::Internal::Types::Union

        member -> { String }

        member -> { Integer }

        member -> { Internal::Types::Boolean }
      end
    end
  end
end
