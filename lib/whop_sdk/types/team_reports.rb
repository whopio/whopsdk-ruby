# frozen_string_literal: true

module Whop_sdk
  module Types
    class TeamReports < Internal::Types::Model
      field :direct_count, -> { Integer }, optional: false, nullable: false

      field :total_count, -> { Integer }, optional: false, nullable: false
    end
  end
end
