public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberRoleDeletedPreviousObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgMemberRoleDeletedPreviousObjectOrganization
        public var user: Auth0.EventStreamCloudEventOrgMemberRoleDeletedPreviousObjectUser
        public var role: Auth0.EventStreamCloudEventOrgMemberRoleDeletedPreviousObjectRole

        public init(
            organization: Auth0.EventStreamCloudEventOrgMemberRoleDeletedPreviousObjectOrganization,
            user: Auth0.EventStreamCloudEventOrgMemberRoleDeletedPreviousObjectUser,
            role: Auth0.EventStreamCloudEventOrgMemberRoleDeletedPreviousObjectRole
        ) {
            self.organization = organization
            self.user = user
            self.role = role
        }
    }
}
