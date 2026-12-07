# frozen_string_literal: true

module Whop_sdk
  module Types
    class RecommendedActionEmailPreview < Internal::Types::Model
      field :html, -> { String }, optional: false, nullable: false

      field :preheader, -> { String }, optional: false, nullable: true

      field :subject, -> { String }, optional: false, nullable: false
    end
  end
end
