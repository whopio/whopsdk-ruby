# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionAdVideoPreview < Internal::Types::Model
      field :call_to_action, -> { Whop_sdk::Types::RecommendedActionAdVideoPreviewCallToAction }, optional: false, nullable: false

      field :headline, -> { String }, optional: false, nullable: false

      field :primary_text, -> { String }, optional: false, nullable: false

      field :url, -> { String }, optional: false, nullable: false

      field :video_id, -> { String }, optional: false, nullable: false

      field :video_url, -> { String }, optional: false, nullable: false
    end
  end
end
