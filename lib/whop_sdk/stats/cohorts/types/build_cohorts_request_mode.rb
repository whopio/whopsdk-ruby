# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Cohorts
      module Types
        module BuildCohortsRequestMode
          extend Whop_sdk::Internal::Types::Enum

          GLOBAL = "global"
          OWNER = "owner"
          PARTNERS = "partners"
          PLATFORMS = "platforms"
          PUBLIC = "public"
        end
      end
    end
  end
end
