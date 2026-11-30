# frozen_string_literal: true

module Whop_sdk
  module Types
    class PayoutFailureLimitCount < Internal::Types::Model
      field :count, -> { Integer }, optional: false, nullable: false

      field :currency, -> { String }, optional: false, nullable: false
    end
  end
end
