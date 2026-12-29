# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionAdImagePreviewAd < Internal::Types::Model
      field :headline, -> { String }, optional: false, nullable: false

      field :image_id, -> { String }, optional: false, nullable: false

      field :image_url, -> { String }, optional: false, nullable: false

      field :primary_text, -> { String }, optional: false, nullable: false
    end
  end
end
