# frozen_string_literal: true

module Whop_sdk
  module MailingAddresses
    module Types
      class ListMailingAddressesResponse < Internal::Types::Model
        field :data, -> { Internal::Types::Array[Whop_sdk::Types::MailingAddress] }, optional: false, nullable: false

        field :page_info, -> { Whop_sdk::MailingAddresses::Types::ListMailingAddressesResponsePageInfo }, optional: false, nullable: false
      end
    end
  end
end
