# frozen_string_literal: true

module Whop_sdk
  module PaymentMethods
    module Types
      class ListPaymentMethodsResponse < Internal::Types::Model
        field :data, -> { Internal::Types::Array[Whop_sdk::Types::PaymentMethodListItem] }, optional: false, nullable: false

        field :page_info, -> { Whop_sdk::PaymentMethods::Types::ListPaymentMethodsResponsePageInfo }, optional: false, nullable: false
      end
    end
  end
end
