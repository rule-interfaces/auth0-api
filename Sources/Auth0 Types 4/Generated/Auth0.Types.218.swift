public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgConnectionRemovedPreviousObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgConnectionRemovedPreviousObjectOrganization
        public var connection: Auth0.EventStreamCloudEventOrgConnectionRemovedPreviousObjectConnection

        public init(organization: Auth0.EventStreamCloudEventOrgConnectionRemovedPreviousObjectOrganization, connection: Auth0.EventStreamCloudEventOrgConnectionRemovedPreviousObjectConnection) {
            self.organization = organization
            self.connection = connection
        }
    }
}
