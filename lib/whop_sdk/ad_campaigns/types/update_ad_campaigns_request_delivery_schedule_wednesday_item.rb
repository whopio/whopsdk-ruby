# frozen_string_literal: true

module Whop_sdk
  module AdCampaigns
    module Types
      class UpdateAdCampaignsRequestDeliveryScheduleWednesdayItem < Internal::Types::Model
        field :end_, -> { String }, optional: false, nullable: false, api_name: "end"

        field :start, -> { String }, optional: false, nullable: false
      end
    end
  end
end
