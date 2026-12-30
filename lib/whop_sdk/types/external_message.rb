# frozen_string_literal: true

module Whop_sdk
  module Types
    # The message outside chat that this message was sent or received as. `object` says which kind it is.
    class ExternalMessage < Internal::Types::Model
      extend Whop_sdk::Internal::Types::Union

      discriminant :object

      member -> { Whop_sdk::Types::ExternalMessageEmail }, key: "EMAIL_MESSAGE"

      member -> { Whop_sdk::Types::ExternalMessageHandwrittenCard }, key: "HANDWRITTEN_CARD"
    end
  end
end
