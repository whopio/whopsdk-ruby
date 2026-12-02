# frozen_string_literal: true

module Whop_sdk
  module Types
    module PaymentMethodTypeSessionCardPresent
      # PaymentMethodTypeSessionCardPresent is an alias for PaymentMethodTypeSessionCardPresentReader

      # @option str [String]
      #
      # @return [untyped]
      def self.load(str)
        ::JSON.parse(str)
      end

      # @option value [untyped]
      #
      # @return [String]
      def self.dump(value)
        ::JSON.generate(value)
      end
    end
  end
end
