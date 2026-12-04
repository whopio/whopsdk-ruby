# frozen_string_literal: true

module Whop_sdk
  module RecommendedActions
    module Types
      class GenerateRecommendedActionsRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: false, nullable: false

        field :prompt, -> { String }, optional: true, nullable: false
      end
    end
  end
end
