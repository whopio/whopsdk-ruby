# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Types
      # Payment controls to change. Only `resolution_center_auto_refund` and `reserve` can change. Whop ignores the
      # other fields, so you can send back the object from `GET`. `resolution_center_auto_refund` requires the
      # `payment:resolution_center` and `company:balance:read` scopes. `reserve` requires `company:balance:read`.
      class UpdateAccountsRequestPaymentControls < Internal::Types::Model
        field :reserve, -> { Whop_sdk::Accounts::Types::UpdateAccountsRequestPaymentControlsReserve }, optional: true, nullable: false

        field :resolution_center_auto_refund, -> { Whop_sdk::Accounts::Types::UpdateAccountsRequestPaymentControlsResolutionCenterAutoRefund }, optional: true, nullable: false
      end
    end
  end
end
