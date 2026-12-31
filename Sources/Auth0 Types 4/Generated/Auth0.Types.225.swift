public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberDeletedPreviousObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgMemberDeletedPreviousObjectOrganization
        public var user: Auth0.EventStreamCloudEventOrgMemberDeletedPreviousObjectUser

        public init(organization: Auth0.EventStreamCloudEventOrgMemberDeletedPreviousObjectOrganization, user: Auth0.EventStreamCloudEventOrgMemberDeletedPreviousObjectUser) {
            self.organization = organization
            self.user = user
        }
    }
}
