# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionWebsitePreview < Internal::Types::Model
      field :app_id, -> { String }, optional: false, nullable: false

      field :arm, -> { String }, optional: false, nullable: true

      field :base_build_id, -> { String }, optional: false, nullable: true

      field :changed_resources, -> { Internal::Types::Array[Whop_sdk::Types::RecommendedActionChangedResource] }, optional: false, nullable: false

      field :draft_build_id, -> { String }, optional: false, nullable: false

      field :flag_key, -> { String }, optional: false, nullable: true

      field :page_paths, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :seo_changes, -> { Internal::Types::Array[Whop_sdk::Types::RecommendedActionSeoChange] }, optional: false, nullable: false

      field :traffic_percent, -> { Integer }, optional: false, nullable: true
    end
  end
end
