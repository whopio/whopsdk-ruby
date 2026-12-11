# frozen_string_literal: true

module Whop_sdk
  module Ads
    module Types
      class DeclineAdsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :note, -> { String }, optional: false, nullable: false

        field :reason, -> { Whop_sdk::Ads::Types::DeclineAdsRequestReason }, optional: false, nullable: false
      end
    end
  end
end
