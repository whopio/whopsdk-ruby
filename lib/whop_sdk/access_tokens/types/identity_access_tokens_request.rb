# frozen_string_literal: true

module Whop_sdk
  module AccessTokens
    module Types
      class IdentityAccessTokensRequest < Internal::Types::Model
        field :audience, -> { String }, optional: false, nullable: false
      end
    end
  end
end
