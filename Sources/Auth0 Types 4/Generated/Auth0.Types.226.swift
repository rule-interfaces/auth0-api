public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberRoleAssignedPreviousObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgMemberRoleAssignedPreviousObjectOrganization
        public var user: Auth0.EventStreamCloudEventOrgMemberRoleAssignedPreviousObjectUser
        public var role: Auth0.EventStreamCloudEventOrgMemberRoleAssignedPreviousObjectRole

        public init(
            organization: Auth0.EventStreamCloudEventOrgMemberRoleAssignedPreviousObjectOrganization,
            user: Auth0.EventStreamCloudEventOrgMemberRoleAssignedPreviousObjectUser,
            role: Auth0.EventStreamCloudEventOrgMemberRoleAssignedPreviousObjectRole
        ) {
            self.organization = organization
            self.user = user
            self.role = role
        }
    }
}
