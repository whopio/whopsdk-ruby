# frozen_string_literal: true

module Whop_sdk
  module Imports
    module Types
      class ListImportsResponse < Internal::Types::Model
        field :data, -> { Internal::Types::Array[Whop_sdk::Types::Import] }, optional: false, nullable: false

        field :page_info, -> { Whop_sdk::Imports::Types::ListImportsResponsePageInfo }, optional: false, nullable: false
      end
    end
  end
end
