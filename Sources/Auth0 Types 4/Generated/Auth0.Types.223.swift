public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberDeletedObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgMemberDeletedObjectOrganization
        public var user: Auth0.EventStreamCloudEventOrgMemberDeletedObjectUser

        public init(organization: Auth0.EventStreamCloudEventOrgMemberDeletedObjectOrganization, user: Auth0.EventStreamCloudEventOrgMemberDeletedObjectUser) {
            self.organization = organization
            self.user = user
        }
    }
}
