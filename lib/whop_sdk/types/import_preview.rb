# frozen_string_literal: true

module Whop_sdk
  module Types
    class ImportPreview < Internal::Types::Model
      field :total, -> { Integer }, optional: false, nullable: false

      field :type, -> { Whop_sdk::Types::ImportPreviewType }, optional: false, nullable: false
    end
  end
end
