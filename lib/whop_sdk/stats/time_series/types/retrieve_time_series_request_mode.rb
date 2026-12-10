# frozen_string_literal: true

module Whop_sdk
  module Stats
    module TimeSeries
      module Types
        module RetrieveTimeSeriesRequestMode
          extend Whop_sdk::Internal::Types::Enum

          OWNER = "owner"
          PARTNERS = "partners"
          PLATFORMS = "platforms"
          PUBLIC = "public"
        end
      end
    end
  end
end
