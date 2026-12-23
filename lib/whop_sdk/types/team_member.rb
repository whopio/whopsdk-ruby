# frozen_string_literal: true

module Whop_sdk
  module Types
    class TeamMember < Internal::Types::Model
      field :account, -> { Whop_sdk::Types::AccountParent }, optional: false, nullable: false

      field :authorized_role, -> { Whop_sdk::Types::TeamMemberAuthorizedRole }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false

      field :email, -> { String }, optional: false, nullable: true

      field :id, -> { String }, optional: false, nullable: false

      field :is_agent, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :is_partner, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :legal_name, -> { String }, optional: false, nullable: true

      field :partner_org_payout_percentage, -> { Integer }, optional: false, nullable: true

      field :reports, -> { Whop_sdk::Types::TeamReports }, optional: false, nullable: true

      field :reports_to_chain, -> { Internal::Types::Array[Whop_sdk::Types::TeamMemberManager] }, optional: false, nullable: true

      field :reports_to_id, -> { String }, optional: false, nullable: true

      field :role, -> { Whop_sdk::Types::TeamMemberRole }, optional: false, nullable: false

      field :status, -> { Whop_sdk::Types::TeamMemberStatus }, optional: false, nullable: false

      field :team_name, -> { String }, optional: false, nullable: true

      field :updated_at, -> { String }, optional: false, nullable: false

      field :user, -> { Whop_sdk::Types::UserSummary }, optional: false, nullable: true
    end
  end
end
