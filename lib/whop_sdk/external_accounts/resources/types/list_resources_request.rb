# frozen_string_literal: true

module Whop_sdk
  module ExternalAccounts
    module Resources
      module Types
        class ListResourcesRequest < Internal::Types::Model
          field :id, -> { String }, optional: false, nullable: false

          field :account_id, -> { String }, optional: false, nullable: false

          field :type, -> { Whop_sdk::ExternalAccounts::Resources::Types::ListResourcesRequestType }, optional: true, nullable: false

          field :first, -> { Integer }, optional: true, nullable: false

          field :after, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
