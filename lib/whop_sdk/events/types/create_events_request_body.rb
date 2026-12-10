# frozen_string_literal: true

module Whop_sdk
  module Events
    module Types
      class CreateEventsRequestBody < Internal::Types::Model
        extend Whop_sdk::Internal::Types::Union

        member -> { Whop_sdk::Types::EventInput }

        member -> { Whop_sdk::Events::Types::CreateEventsRequestBodyEvents }
      end
    end
  end
end
