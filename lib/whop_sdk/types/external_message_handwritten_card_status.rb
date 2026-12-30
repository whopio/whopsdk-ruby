# frozen_string_literal: true

module Whop_sdk
  module Types
    module ExternalMessageHandwrittenCardStatus
      extend Whop_sdk::Internal::Types::Enum

      PROCESSING = "processing"
      MAILED = "mailed"
      CANCELED = "canceled"
    end
  end
end
