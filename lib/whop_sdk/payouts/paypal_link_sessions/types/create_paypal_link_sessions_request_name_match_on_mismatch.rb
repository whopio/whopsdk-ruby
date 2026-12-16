# frozen_string_literal: true

module Whop_sdk
  module Payouts
    module PaypalLinkSessions
      module Types
        module CreatePaypalLinkSessionsRequestNameMatchOnMismatch
          extend Whop_sdk::Internal::Types::Enum

          REJECT = "reject"
          ACCEPT = "accept"
        end
      end
    end
  end
end
