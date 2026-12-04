# frozen_string_literal: true

module Whop_sdk
  module Stats
    module Cohorts
      module Types
        class BuildCohortsResponse < Internal::Types::Model
          field :data, -> { Whop_sdk::Types::StatsCohorts }, optional: false, nullable: false
        end
      end
    end
  end
end
