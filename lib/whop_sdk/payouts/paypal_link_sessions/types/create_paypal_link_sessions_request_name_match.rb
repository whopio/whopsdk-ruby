# frozen_string_literal: true

module Whop_sdk
  module Payouts
    module PaypalLinkSessions
      module Types
        # Name matching for this PayPal login session on a business account.
        class CreatePaypalLinkSessionsRequestNameMatch < Internal::Types::Model
          field :minimum_similarity, -> { Integer }, optional: true, nullable: false

          field :on_mismatch, -> { Whop_sdk::Payouts::PaypalLinkSessions::Types::CreatePaypalLinkSessionsRequestNameMatchOnMismatch }, optional: false, nullable: false
        end
      end
    end
  end
end
