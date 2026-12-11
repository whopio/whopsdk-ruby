# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionBlastPreview < Internal::Types::Model
      field :audience, -> { Whop_sdk::Types::RecommendedActionBlastAudience }, optional: false, nullable: false

      field :email, -> { Whop_sdk::Types::RecommendedActionEmailPreview }, optional: false, nullable: true
    end
  end
end
