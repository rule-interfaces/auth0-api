public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberAddedObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgMemberAddedObjectOrganization
        public var user: Auth0.EventStreamCloudEventOrgMemberAddedObjectUser

        public init(organization: Auth0.EventStreamCloudEventOrgMemberAddedObjectOrganization, user: Auth0.EventStreamCloudEventOrgMemberAddedObjectUser) {
            self.organization = organization
            self.user = user
        }
    }
}
