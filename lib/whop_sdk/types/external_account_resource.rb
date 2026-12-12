# frozen_string_literal: true

module Whop_sdk
  module Types
    class ExternalAccountResource < Internal::Types::Model
      field :external_id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: true

      field :shared, -> { Internal::Types::Boolean }, optional: false, nullable: true

      field :type, -> { Whop_sdk::Types::ExternalAccountResourceType }, optional: false, nullable: false
    end
  end
end
