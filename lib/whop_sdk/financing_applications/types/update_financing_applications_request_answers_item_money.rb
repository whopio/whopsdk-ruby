# frozen_string_literal: true

module Whop_sdk
  module FinancingApplications
    module Types
      # Price answer, such as `max_product_price`. At least 2,500 USD, or the same in another currency. `null` clears
      # the price.
      class UpdateFinancingApplicationsRequestAnswersItemMoney < Internal::Types::Model
        field :amount, -> { String }, optional: false, nullable: false

        field :currency, -> { Whop_sdk::FinancingApplications::Types::UpdateFinancingApplicationsRequestAnswersItemMoneyCurrency }, optional: false, nullable: false
      end
    end
  end
end
