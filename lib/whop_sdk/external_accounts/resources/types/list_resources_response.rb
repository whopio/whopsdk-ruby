# frozen_string_literal: true

module Whop_sdk
  module ExternalAccounts
    module Resources
      module Types
        class ListResourcesResponse < Internal::Types::Model
          field :data, -> { Internal::Types::Array[Whop_sdk::Types::ExternalAccountResource] }, optional: false, nullable: false

          field :page_info, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: false
        end
      end
    end
  end
end
