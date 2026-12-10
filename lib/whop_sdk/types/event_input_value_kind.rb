# frozen_string_literal: true

module Whop_sdk
  module Types
    module EventInputValueKind
      extend Whop_sdk::Internal::Types::Enum

      CURRENCY = "currency"
      TIME = "time"
      DISTANCE = "distance"
      COUNT = "count"
      DATA_SIZE = "data_size"
      MASS = "mass"
      ENERGY = "energy"
      VOLUME = "volume"
      AREA = "area"
    end
  end
end
