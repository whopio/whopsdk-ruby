# frozen_string_literal: true

module Whop_sdk
  module Users
    module OauthGrants
      module Types
        class RevokeOauthGrantsRequest < Internal::Types::Model
          field :id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end
