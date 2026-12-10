# frozen_string_literal: true

module Whop_sdk
  module Types
    # How fast a page or a screen loaded. Times count from the start of the load, in milliseconds. Leave out a number
    # that is not final, or that the client does not measure.
    class EventInputPerformance < Internal::Types::Model
      field :cached_resource_count, -> { Integer }, optional: true, nullable: false

      field :cls, -> { Integer }, optional: true, nullable: false

      field :cpu_ms, -> { Integer }, optional: true, nullable: false

      field :fcp_ms, -> { Integer }, optional: true, nullable: false

      field :frame_count, -> { Integer }, optional: true, nullable: false

      field :frozen_frame_count, -> { Integer }, optional: true, nullable: false

      field :hydration_ms, -> { Integer }, optional: true, nullable: false

      field :inp_ms, -> { Integer }, optional: true, nullable: false

      field :lcp_ms, -> { Integer }, optional: true, nullable: false

      field :load_type, -> { Whop_sdk::Types::EventInputPerformanceLoadType }, optional: true, nullable: false

      field :resource_count, -> { Integer }, optional: true, nullable: false

      field :resource_transfer_bytes, -> { Integer }, optional: true, nullable: false

      field :script_count, -> { Integer }, optional: true, nullable: false

      field :script_decoded_bytes, -> { Integer }, optional: true, nullable: false

      field :script_transfer_bytes, -> { Integer }, optional: true, nullable: false

      field :slow_frame_count, -> { Integer }, optional: true, nullable: false

      field :tbt_ms, -> { Integer }, optional: true, nullable: false

      field :ttfb_ms, -> { Integer }, optional: true, nullable: false

      field :ttid_ms, -> { Integer }, optional: true, nullable: false
    end
  end
end
