# frozen_string_literal: true

module Whop_sdk
  module Types
    class ExternalMessageHandwrittenCard < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :mailed_at, -> { String }, optional: false, nullable: true

      field :mailing_address_id, -> { String }, optional: false, nullable: false

      field :status, -> { Whop_sdk::Types::ExternalMessageHandwrittenCardStatus }, optional: false, nullable: false
    end
  end
end
