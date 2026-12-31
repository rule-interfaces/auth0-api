public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgConnectionRemovedObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgConnectionRemovedObjectOrganization
        public var connection: Auth0.EventStreamCloudEventOrgConnectionRemovedObjectConnection

        public init(organization: Auth0.EventStreamCloudEventOrgConnectionRemovedObjectOrganization, connection: Auth0.EventStreamCloudEventOrgConnectionRemovedObjectConnection) {
            self.organization = organization
            self.connection = connection
        }
    }
}
