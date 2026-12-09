# frozen_string_literal: true

module Whop_sdk
  module Experiments
    module Types
      module CreateExperimentsRequestBucketBy
        extend Whop_sdk::Internal::Types::Enum

        USER = "user"
        ACCOUNT = "account"
        ANONYMOUS = "anonymous"
        MEMBER = "member"
      end
    end
  end
end
