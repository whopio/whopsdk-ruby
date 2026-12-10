# frozen_string_literal: true

module Whop_sdk
  module Types
    # The postal address that the event is about, such as the billing address of a purchase.
    class EventInputAddress < Internal::Types::Model
      field :city, -> { String }, optional: true, nullable: false

      field :country, -> { String }, optional: true, nullable: false

      field :line1, -> { String }, optional: true, nullable: false

      field :line2, -> { String }, optional: true, nullable: false

      field :postal_code, -> { String }, optional: true, nullable: false

      field :region, -> { String }, optional: true, nullable: false
    end
  end
end
