# frozen_string_literal: true

module Whop_sdk
  module TeamMembers
    module Types
      class UpdateTeamMembersRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :authorized_role_id, -> { String }, optional: true, nullable: false

        field :partner_org_payout_percentage, -> { Integer }, optional: true, nullable: false

        field :reports_to_id, -> { String }, optional: true, nullable: false

        field :role, -> { Whop_sdk::TeamMembers::Types::UpdateTeamMembersRequestRole }, optional: true, nullable: false

        field :team_name, -> { String }, optional: true, nullable: false
      end
    end
  end
end
