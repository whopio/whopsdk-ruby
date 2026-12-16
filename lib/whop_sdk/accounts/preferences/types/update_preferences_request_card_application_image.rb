# frozen_string_literal: true

module Whop_sdk
  module Accounts
    module Preferences
      module Types
        # The card image on the hosted card application of this account and its subaccounts, in place of the Whop Card,
        # replaced as a whole. Pass a JSON object containing an `id` from [Create
        # File](/api-reference/files/create-file). Use a PNG, JPEG or WebP of at most 5 MB. It is cropped to the card's
        # 330:208 shape, so 1320 × 832 pixels fits best. Pass `null` to remove it, so the account shows its parent's
        # image or the Whop Card. The account needs custom cards turned on by Whop first. Until then, setting an image
        # is refused. Requires the `payout:account:update` scope on your API key.
        class UpdatePreferencesRequestCardApplicationImage < Internal::Types::Model
          field :id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end
