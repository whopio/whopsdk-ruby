# frozen_string_literal: true

module Whop_sdk
  module AccessTokens
    module Types
      class IdentityAccessTokensResponse < Internal::Types::Model
        field :expires_at, -> { String }, optional: false, nullable: false

        field :token, -> { String }, optional: false, nullable: false
      end
    end
  end
end
