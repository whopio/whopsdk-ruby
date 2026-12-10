# frozen_string_literal: true

module Whop_sdk
  module Types
    # The main thing that the actor acted on, such as the product of a product page.
    class EventInputSubject < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :resource_type, -> { String }, optional: false, nullable: false
    end
  end
end
