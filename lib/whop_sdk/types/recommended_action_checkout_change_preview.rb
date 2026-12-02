# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionCheckoutChangePreview < Internal::Types::Model
      field :control, -> { Whop_sdk::Types::RecommendedActionCheckoutPreviewSide }, optional: false, nullable: false

      field :plan_id, -> { String }, optional: false, nullable: false

      field :treatment, -> { Whop_sdk::Types::RecommendedActionCheckoutPreviewSide }, optional: false, nullable: false
    end
  end
end
