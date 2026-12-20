# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionAdConversionEventFunnelStep < Internal::Types::Model
      field :count, -> { Integer }, optional: false, nullable: false

      field :event, -> { String }, optional: false, nullable: false
    end
  end
end
