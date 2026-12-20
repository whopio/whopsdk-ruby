# frozen_string_literal: true

module Whop_sdk
  module Types
    class Product < Internal::Types::Model
      field :account, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: true

      field :average_review_rating, -> { Integer }, optional: false, nullable: false

      field :business_type, -> { String }, optional: false, nullable: true

      field :collect_shipping_address, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false

      field :custom_cta, -> { Whop_sdk::Types::ProductCustomCta }, optional: false, nullable: true

      field :custom_cta_url, -> { String }, optional: false, nullable: true

      field :custom_statement_descriptor, -> { String }, optional: false, nullable: true

      field :default_variant, -> { Whop_sdk::Types::ProductPublicVariant }, optional: false, nullable: true

      field :description, -> { String }, optional: false, nullable: true

      field :dimensions, -> { Whop_sdk::Types::ProductDimensions }, optional: false, nullable: true

      field :experiences, -> { Internal::Types::Array[Whop_sdk::Types::ProductExperience] }, optional: false, nullable: false

      field :external_identifier, -> { String }, optional: false, nullable: true

      field :faq, -> { Internal::Types::Array[Whop_sdk::Types::ProductFaq] }, optional: false, nullable: false

      field :gallery_images, -> { Internal::Types::Array[Whop_sdk::Types::ProductGalleryImage] }, optional: false, nullable: false

      field :global_affiliate_percentage, -> { Integer }, optional: false, nullable: true

      field :global_affiliate_status, -> { Whop_sdk::Types::ProductGlobalAffiliateStatus }, optional: false, nullable: true

      field :headline, -> { String }, optional: false, nullable: true

      field :id, -> { String }, optional: false, nullable: false

      field :industry_type, -> { String }, optional: false, nullable: true

      field :labels, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :logo_url, -> { String }, optional: false, nullable: true

      field :marketplace_status, -> { Whop_sdk::Types::ProductMarketplaceStatus }, optional: false, nullable: false

      field :member_affiliate_percentage, -> { Integer }, optional: false, nullable: true

      field :member_affiliate_status, -> { Whop_sdk::Types::ProductMemberAffiliateStatus }, optional: false, nullable: true

      field :member_count, -> { Integer }, optional: false, nullable: false

      field :metadata, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: true

      field :owner_user, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: true

      field :product_page_config, -> { Whop_sdk::Types::ProductPageConfig }, optional: false, nullable: false

      field :product_tax_code, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: true

      field :published_reviews_count, -> { Integer }, optional: false, nullable: false

      field :route, -> { String }, optional: false, nullable: false

      field :tax_category, -> { Whop_sdk::Types::ProductTaxCategory }, optional: false, nullable: true

      field :tax_category_set_by, -> { Whop_sdk::Types::ProductTaxCategorySetBy }, optional: false, nullable: true

      field :title, -> { String }, optional: false, nullable: false

      field :transferable, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :updated_at, -> { String }, optional: false, nullable: false

      field :variant_attributes, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: true

      field :variants, -> { Internal::Types::Array[Whop_sdk::Types::VariantListItem] }, optional: false, nullable: true

      field :verified, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :visibility, -> { String }, optional: false, nullable: true

      field :weight, -> { Whop_sdk::Types::ProductWeight }, optional: false, nullable: true
    end
  end
end
