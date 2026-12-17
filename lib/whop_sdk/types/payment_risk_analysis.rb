# frozen_string_literal: true

module Whop_sdk
  module Types
    class PaymentRiskAnalysis < Internal::Types::Model
      field :authorization_rate, -> { Integer }, optional: false, nullable: true

      field :billing_country_matches_ip, -> { Internal::Types::Boolean }, optional: false, nullable: true

      field :ip_address, -> { String }, optional: false, nullable: true

      field :ip_city, -> { String }, optional: false, nullable: true

      field :ip_country, -> { String }, optional: false, nullable: true

      field :ip_latitude, -> { Integer }, optional: false, nullable: true

      field :ip_longitude, -> { Integer }, optional: false, nullable: true

      field :ip_region, -> { String }, optional: false, nullable: true

      field :name_email_similarity, -> { Integer }, optional: false, nullable: true

      field :related_customers_count, -> { Integer }, optional: false, nullable: true

      field :related_payments_count, -> { Integer }, optional: false, nullable: true

      field :shipping_country_matches_ip, -> { Internal::Types::Boolean }, optional: false, nullable: true
    end
  end
end
