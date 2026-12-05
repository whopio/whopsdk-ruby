# frozen_string_literal: true

module Whop_sdk
  module Types
    class ImportCount < Internal::Types::Model
      field :created, -> { Integer }, optional: false, nullable: false

      field :failed, -> { Integer }, optional: false, nullable: false

      field :skipped, -> { Integer }, optional: false, nullable: false

      field :total, -> { Integer }, optional: false, nullable: false

      field :type, -> { Whop_sdk::Types::ImportCountType }, optional: false, nullable: false

      field :updated, -> { Integer }, optional: false, nullable: false
    end
  end
end
