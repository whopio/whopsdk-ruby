# frozen_string_literal: true

module Whop_sdk
  module Types
    module CardTransactionAuthorizationMethod
      extend Whop_sdk::Internal::Types::Enum

      ECOMMERCE = "ecommerce"
      PRESENTMENT = "presentment"
      MOTO = "moto"
      UNATTENDED_TERMINAL = "unattended_terminal"
      VERIFICATION = "verification"
    end
  end
end
