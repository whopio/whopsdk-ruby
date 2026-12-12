# frozen_string_literal: true

module Whop_sdk
  module Articles
    module Types
      # Image shown for the article. The file must be an image and must finish its upload first. Replaced as a whole.
      # Send `null` to remove it.
      class CreateArticlesRequestThumbnail < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
