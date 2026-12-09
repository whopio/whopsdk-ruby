# frozen_string_literal: true

module Whop_sdk
  module Types
    module ExperimentResourceReferenceObject
      extend Whop_sdk::Internal::Types::Enum

      APP = "app"
      APP_BUILD = "app_build"
      PRODUCT = "product"
      PLAN = "plan"
      ACCOUNT = "account"
      CHECKOUT_CONFIGURATION = "checkout_configuration"
      AUTOMATION = "automation"
    end
  end
end
