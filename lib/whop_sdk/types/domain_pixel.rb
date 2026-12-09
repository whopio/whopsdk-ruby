# frozen_string_literal: true

module Whop_sdk
  module Types
    class DomainPixel < Internal::Types::Model
      field :audit, -> { Whop_sdk::Types::DomainPixelAudit }, optional: false, nullable: true

      field :state, -> { Whop_sdk::Types::DomainPixelState }, optional: false, nullable: true
    end
  end
end
