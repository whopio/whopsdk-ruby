# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionBlastAudience < Internal::Types::Model
      field :count, -> { Integer }, optional: false, nullable: false

      field :label, -> { String }, optional: false, nullable: false
    end
  end
end
