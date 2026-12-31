public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberAddedPreviousObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgMemberAddedPreviousObjectOrganization
        public var user: Auth0.EventStreamCloudEventOrgMemberAddedPreviousObjectUser

        public init(organization: Auth0.EventStreamCloudEventOrgMemberAddedPreviousObjectOrganization, user: Auth0.EventStreamCloudEventOrgMemberAddedPreviousObjectUser) {
            self.organization = organization
            self.user = user
        }
    }
}
