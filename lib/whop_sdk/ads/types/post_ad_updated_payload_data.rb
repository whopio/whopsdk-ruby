# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      class PostAdUpdatedPayloadData < Internal::Types::Model
        field :ad_campaign, -> { Whop_sdk::Types::AdEntityReference }, optional: false, nullable: false

        field :ad_group, -> { Whop_sdk::Types::AdEntityReference }, optional: false, nullable: false

        field :appeal_available_at, -> { String }, optional: false, nullable: true

        field :call_to_action, -> { Whop_sdk::Ads::Types::PostAdUpdatedPayloadDataCallToAction }, optional: false, nullable: true

        field :content_review, -> { Whop_sdk::Types::AdContentReview }, optional: false, nullable: false

        field :created_at, -> { String }, optional: false, nullable: false

        field :creatives, -> { Internal::Types::Array[Whop_sdk::Types::AdCreative] }, optional: false, nullable: false

        field :decline_note, -> { String }, optional: false, nullable: true

        field :decline_reason, -> { Whop_sdk::Ads::Types::PostAdUpdatedPayloadDataDeclineReason }, optional: false, nullable: true

        field :delivery_status, -> { Whop_sdk::Ads::Types::PostAdUpdatedPayloadDataDeliveryStatus }, optional: false, nullable: false

        field :descriptions, -> { Internal::Types::Array[Whop_sdk::Types::AdText] }, optional: false, nullable: false

        field :headlines, -> { Internal::Types::Array[Whop_sdk::Types::AdText] }, optional: false, nullable: false

        field :id, -> { String }, optional: false, nullable: false

        field :issues, -> { Internal::Types::Array[Whop_sdk::Types::AdPlatformIssue] }, optional: false, nullable: false

        field :post_url, -> { String }, optional: false, nullable: true

        field :primary_texts, -> { Internal::Types::Array[Whop_sdk::Types::AdText] }, optional: false, nullable: false

        field :reference_files, -> { Internal::Types::Array[Whop_sdk::Types::File] }, optional: false, nullable: false

        field :status, -> { Whop_sdk::Ads::Types::PostAdUpdatedPayloadDataStatus }, optional: false, nullable: false

        field :title, -> { String }, optional: false, nullable: true

        field :updated_at, -> { String }, optional: false, nullable: false

        field :url, -> { String }, optional: false, nullable: true

        field :url_parameters, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: false
      end
    end
  end
end
