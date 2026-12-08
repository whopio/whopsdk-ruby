# frozen_string_literal: true

module Whop_sdk
  module Types
    class AdStatBreakdown < Internal::Types::Model
      field :dimension, -> { Whop_sdk::Types::AdStatBreakdownDimension }, optional: false, nullable: false

      field :impressions, -> { Integer }, optional: false, nullable: false

      field :spend, -> { Whop_sdk::Types::Money }, optional: false, nullable: false

      field :value, -> { String }, optional: false, nullable: false
    end
  end
end
