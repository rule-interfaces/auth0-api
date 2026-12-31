public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberRoleDeletedObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgMemberRoleDeletedObjectOrganization
        public var user: Auth0.EventStreamCloudEventOrgMemberRoleDeletedObjectUser
        public var role: Auth0.EventStreamCloudEventOrgMemberRoleDeletedObjectRole

        public init(
            organization: Auth0.EventStreamCloudEventOrgMemberRoleDeletedObjectOrganization,
            user: Auth0.EventStreamCloudEventOrgMemberRoleDeletedObjectUser,
            role: Auth0.EventStreamCloudEventOrgMemberRoleDeletedObjectRole
        ) {
            self.organization = organization
            self.user = user
            self.role = role
        }
    }
}
