# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionAdConversionEventPreview < Internal::Types::Model
      field :ad_group_id, -> { String }, optional: false, nullable: false

      field :conversion_event, -> { Whop_sdk::Types::ConversionEvent }, optional: false, nullable: true

      field :funnel, -> { Internal::Types::Array[Whop_sdk::Types::RecommendedActionAdConversionEventFunnelStep] }, optional: false, nullable: false

      field :previous_conversion_event, -> { String }, optional: false, nullable: false
    end
  end
end
