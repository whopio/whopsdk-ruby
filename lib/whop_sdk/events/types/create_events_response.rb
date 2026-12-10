# frozen_string_literal: true

module Whop_sdk
  module Events
    module Types
      class CreateEventsResponse < Internal::Types::Model
        extend Whop_sdk::Internal::Types::Union

        member -> { Whop_sdk::Events::Types::CreateEventsResponseID }

        member -> { Whop_sdk::Events::Types::CreateEventsResponseEvents }
      end
    end
  end
end
