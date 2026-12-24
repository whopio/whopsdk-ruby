# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionSeoChange < Internal::Types::Model
      field :after, -> { Whop_sdk::Types::RecommendedActionSeoPage }, optional: false, nullable: false

      field :before, -> { Whop_sdk::Types::RecommendedActionSeoPage }, optional: false, nullable: false

      field :path, -> { String }, optional: false, nullable: false
    end
  end
end
