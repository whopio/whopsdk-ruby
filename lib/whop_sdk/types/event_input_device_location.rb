# frozen_string_literal: true

module Whop_sdk
  module Types
    # Where the device was when the event happened, as its location services report it. Send it only after the person
    # allows location access. Whop sets the location of the IP address itself.
    class EventInputDeviceLocation < Internal::Types::Model
      field :accuracy_meters, -> { Integer }, optional: true, nullable: false

      field :latitude, -> { Integer }, optional: false, nullable: false

      field :longitude, -> { Integer }, optional: false, nullable: false
    end
  end
end
