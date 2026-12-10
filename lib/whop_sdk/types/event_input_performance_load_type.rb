# frozen_string_literal: true

module Whop_sdk
  module Types
    module EventInputPerformanceLoadType
      extend Whop_sdk::Internal::Types::Enum

      NAVIGATE = "navigate"
      RELOAD = "reload"
      BACK_FORWARD = "back_forward"
      BACK_FORWARD_CACHE = "back_forward_cache"
      PRERENDER = "prerender"
      RESTORE = "restore"
      SOFT_NAVIGATION = "soft_navigation"
      COLD_START = "cold_start"
      WARM_START = "warm_start"
    end
  end
end
