public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberRoleAssignedObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgMemberRoleAssignedObjectOrganization
        public var user: Auth0.EventStreamCloudEventOrgMemberRoleAssignedObjectUser
        public var role: Auth0.EventStreamCloudEventOrgMemberRoleAssignedObjectRole

        public init(
            organization: Auth0.EventStreamCloudEventOrgMemberRoleAssignedObjectOrganization,
            user: Auth0.EventStreamCloudEventOrgMemberRoleAssignedObjectUser,
            role: Auth0.EventStreamCloudEventOrgMemberRoleAssignedObjectRole
        ) {
            self.organization = organization
            self.user = user
            self.role = role
        }
    }
}
