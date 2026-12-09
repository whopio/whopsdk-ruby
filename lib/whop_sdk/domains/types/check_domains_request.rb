# frozen_string_literal: true

module Whop_sdk
  module Domains
    module Types
      class CheckDomainsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :pixel_audit, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
