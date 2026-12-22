# frozen_string_literal: true

module Whop_sdk
  module Types
    module AudienceHashedFilePurpose
      extend Whop_sdk::Internal::Types::Enum

      TARGETING = "targeting"
      LOOKALIKE_SEED = "lookalike_seed"
      EXCLUSION = "exclusion"
    end
  end
end
