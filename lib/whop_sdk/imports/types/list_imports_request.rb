# frozen_string_literal: true

module Whop_sdk
  module Imports
    module Types
      class ListImportsRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: false, nullable: false

        field :first, -> { Integer }, optional: true, nullable: false

        field :after, -> { String }, optional: true, nullable: false

        field :last, -> { Integer }, optional: true, nullable: false

        field :before, -> { String }, optional: true, nullable: false

        field :order, -> { Whop_sdk::Imports::Types::ListImportsRequestOrder }, optional: true, nullable: false

        field :direction, -> { Whop_sdk::Imports::Types::ListImportsRequestDirection }, optional: true, nullable: false
      end
    end
  end
end
