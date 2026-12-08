# frozen_string_literal: true

module Whop_sdk
  module Partners
    module Businesses
      module Earnings
        module Types
          class ListEarningsResponseDataItemResourceIncomeSource < Internal::Types::Model
            field :created_at, -> { String }, optional: false, nullable: false

            field :id, -> { String }, optional: false, nullable: false

            field :income_source, -> { Whop_sdk::Partners::Businesses::Earnings::Types::ListEarningsResponseDataItemResourceIncomeSourceIncomeSource }, optional: false, nullable: false

            field :object, -> { Whop_sdk::Partners::Businesses::Earnings::Types::ListEarningsResponseDataItemResourceIncomeSourceObject }, optional: false, nullable: false
          end
        end
      end
    end
  end
end
