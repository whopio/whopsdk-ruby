# frozen_string_literal: true

module Whop_sdk
  module Types
    class AdsCertification < Internal::Types::Model
      field :business_name, -> { String }, optional: false, nullable: true

      field :business_type, -> { Whop_sdk::Types::AdsCertificationBusinessType }, optional: false, nullable: true

      field :certification_type, -> { Whop_sdk::Types::AdsCertificationCertificationType }, optional: false, nullable: false

      field :countries, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :url, -> { String }, optional: false, nullable: true
    end
  end
end
