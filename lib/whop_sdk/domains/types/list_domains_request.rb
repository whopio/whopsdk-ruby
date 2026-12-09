# frozen_string_literal: true

module Whop_sdk
  module Domains
    module Types
      class ListDomainsRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: true, nullable: false

        field :app_id, -> { String }, optional: true, nullable: false

        field :status, -> { Whop_sdk::Domains::Types::ListDomainsRequestStatus }, optional: true, nullable: false

        field :order, -> { Whop_sdk::Domains::Types::ListDomainsRequestOrder }, optional: true, nullable: false

        field :direction, -> { Whop_sdk::Domains::Types::ListDomainsRequestDirection }, optional: true, nullable: false

        field :first, -> { Integer }, optional: true, nullable: false

        field :after, -> { String }, optional: true, nullable: false

        field :last, -> { Integer }, optional: true, nullable: false

        field :before, -> { String }, optional: true, nullable: false

        field :search, -> { String }, optional: true, nullable: false

        field :tlds, -> { String }, optional: true, nullable: false

        field :domain, -> { String }, optional: true, nullable: false

        field :verification, -> { Whop_sdk::Domains::Types::ListDomainsRequestVerification }, optional: true, nullable: false

        field :registration, -> { Whop_sdk::Domains::Types::ListDomainsRequestRegistration }, optional: true, nullable: false

        field :platform, -> { Whop_sdk::Domains::Types::ListDomainsRequestPlatform }, optional: true, nullable: false

        field :subdomain, -> { Whop_sdk::Domains::Types::ListDomainsRequestSubdomain }, optional: true, nullable: false

        field :website, -> { Whop_sdk::Domains::Types::ListDomainsRequestWebsite }, optional: true, nullable: false

        field :apple_pay, -> { Whop_sdk::Domains::Types::ListDomainsRequestApplePay }, optional: true, nullable: false

        field :pixel, -> { Whop_sdk::Domains::Types::ListDomainsRequestPixel }, optional: true, nullable: false

        field :email, -> { Whop_sdk::Domains::Types::ListDomainsRequestEmail }, optional: true, nullable: false

        field :transfer, -> { Whop_sdk::Domains::Types::ListDomainsRequestTransfer }, optional: true, nullable: false

        field :audit_type, -> { Whop_sdk::Domains::Types::ListDomainsRequestAuditType }, optional: true, nullable: false
      end
    end
  end
end
