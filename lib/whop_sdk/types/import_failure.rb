# frozen_string_literal: true

module Whop_sdk
  module Types
    class ImportFailure < Internal::Types::Model
      field :message, -> { String }, optional: false, nullable: false

      field :source_id, -> { String }, optional: false, nullable: false

      field :type, -> { Whop_sdk::Types::ImportFailureType }, optional: false, nullable: false
    end
  end
end
