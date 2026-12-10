# frozen_string_literal: true

module Whop_sdk
  module AccessTokens
    module Types
      class IdentityAccessTokensRequest < Internal::Types::Model
        field :audience, -> { String }, optional: false, nullable: false

        field :permissions, -> { Internal::Types::Array[String] }, optional: true, nullable: false

        field :resource_id, -> { String }, optional: true, nullable: false
      end
    end
  end
end
