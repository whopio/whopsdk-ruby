# frozen_string_literal: true

module Whop_sdk
  module Types
    module EventInputType
      extend Whop_sdk::Internal::Types::Enum

      VIEW = "view"
      IMPRESSION = "impression"
      CLICK = "click"
      INPUT = "input"
      SUBMIT = "submit"
      IDENTIFY = "identify"
      CREATE = "create"
      UPDATE = "update"
      DELETE = "delete"
      LOG = "log"
    end
  end
end
