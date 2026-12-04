# frozen_string_literal: true

module Whop_sdk
  module AdCampaigns
    module Types
      class CreateAdCampaignsRequestDeliveryScheduleWednesdayItem < Internal::Types::Model
        field :end_, -> { String }, optional: false, nullable: false, api_name: "end"

        field :start, -> { String }, optional: false, nullable: false
      end
    end
  end
end
