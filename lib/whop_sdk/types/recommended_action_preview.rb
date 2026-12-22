# frozen_string_literal: true

module Whop_sdk
  module Types
    # The change a recommended action makes when it runs, to show before running it. A website change has `app_id`. A
    # checkout change has `plan_id`. An email has `html`. A member blast has `audience`. A video ad has `video_url`. An
    # image ad has `image_url`. A new version of an automation has `automation_id`. An ad group switching the event it
    # optimizes for has `previous_conversion_event`. New shapes can be added, so skip a preview you do not recognize.
    class RecommendedActionPreview < Internal::Types::Model
      extend Whop_sdk::Internal::Types::Union

      member -> { Whop_sdk::Types::RecommendedActionWebsitePreview }

      member -> { Whop_sdk::Types::RecommendedActionCheckoutChangePreview }

      member -> { Whop_sdk::Types::RecommendedActionEmailPreview }

      member -> { Whop_sdk::Types::RecommendedActionBlastPreview }

      member -> { Whop_sdk::Types::RecommendedActionAdVideoPreview }

      member -> { Whop_sdk::Types::RecommendedActionAdImagePreview }

      member -> { Whop_sdk::Types::RecommendedActionAutomationPreview }

      member -> { Whop_sdk::Types::RecommendedActionAdConversionEventPreview }
    end
  end
end
