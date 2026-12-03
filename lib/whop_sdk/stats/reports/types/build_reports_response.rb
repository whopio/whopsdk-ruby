# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Reports
      module Types
        class BuildReportsResponse < Internal::Types::Model
          field :data, -> { Whop_sdk::Types::StatsReport }, optional: false, nullable: false

          field :page_info, -> { Whop_sdk::Types::StatsPageInfo }, optional: false, nullable: false
        end
      end
    end
  end
end
