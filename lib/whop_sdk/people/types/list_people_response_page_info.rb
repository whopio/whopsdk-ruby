# frozen_string_literal: true

module Whop_sdk
  module People
    module Types
      class ListPeopleResponsePageInfo < Internal::Types::Model
        field :end_cursor, -> { String }, optional: true, nullable: false

        field :has_next_page, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :has_previous_page, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :start_cursor, -> { String }, optional: true, nullable: false

        field :total_count, -> { Integer }, optional: false, nullable: true

        field :total_count_capped, -> { Internal::Types::Boolean }, optional: false, nullable: false
      end
    end
  end
end
