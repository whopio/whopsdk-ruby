# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionAdImagePreview < Internal::Types::Model
      field :ads, -> { Internal::Types::Array[Whop_sdk::Types::RecommendedActionAdImagePreviewAd] }, optional: true, nullable: false

      field :call_to_action, -> { Whop_sdk::Types::RecommendedActionAdImagePreviewCallToAction }, optional: false, nullable: false

      field :headline, -> { String }, optional: false, nullable: false

      field :image_id, -> { String }, optional: false, nullable: false

      field :image_url, -> { String }, optional: false, nullable: false

      field :primary_text, -> { String }, optional: false, nullable: false

      field :url, -> { String }, optional: false, nullable: false
    end
  end
end
