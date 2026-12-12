# frozen_string_literal: true

module Whop_sdk
  module Articles
    module Types
      class ListArticlesRequest < Internal::Types::Model
        field :experience_id, -> { String }, optional: true, nullable: false

        field :category, -> { String }, optional: true, nullable: false

        field :query, -> { String }, optional: true, nullable: false

        field :external_id, -> { String }, optional: true, nullable: false

        field :order, -> { Whop_sdk::Articles::Types::ListArticlesRequestOrder }, optional: true, nullable: false

        field :direction, -> { Whop_sdk::Articles::Types::ListArticlesRequestDirection }, optional: true, nullable: false

        field :first, -> { Integer }, optional: true, nullable: false

        field :after, -> { String }, optional: true, nullable: false

        field :last, -> { Integer }, optional: true, nullable: false

        field :before, -> { String }, optional: true, nullable: false
      end
    end
  end
end
