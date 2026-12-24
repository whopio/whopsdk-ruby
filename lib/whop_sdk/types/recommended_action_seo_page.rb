# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionSeoPage < Internal::Types::Model
      field :description, -> { String }, optional: false, nullable: true

      field :heading, -> { String }, optional: false, nullable: true

      field :images_missing_alt, -> { Integer }, optional: false, nullable: false

      field :title, -> { String }, optional: false, nullable: true
    end
  end
end
