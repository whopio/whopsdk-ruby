# frozen_string_literal: true

module Whop_sdk
  module ExternalAccounts
    module Types
      module ConnectExternalAccountsRequestPlatform
        extend Whop_sdk::Internal::Types::Enum

        TIKTOK = "tiktok"
        LINKEDIN = "linkedin"
        YOUTUBE = "youtube"
        X = "x"
        QUICKBOOKS = "quickbooks"
        STRIPE = "stripe"
        SQUARE = "square"
        PAYPAL = "paypal"
        SLACK = "slack"
      end
    end
  end
end
