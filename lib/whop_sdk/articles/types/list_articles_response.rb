# frozen_string_literal: true

module Whop_sdk
  module Articles
    module Types
      class ListArticlesResponse < Internal::Types::Model
        field :data, -> { Internal::Types::Array[Whop_sdk::Types::Article] }, optional: false, nullable: false

        field :page_info, -> { Whop_sdk::Articles::Types::ListArticlesResponsePageInfo }, optional: false, nullable: false
      end
    end
  end
end
