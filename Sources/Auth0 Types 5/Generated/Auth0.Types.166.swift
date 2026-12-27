public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventContext: Hashable, Sendable, JSON.Coded {
        public var tenant: Auth0.EventStreamCloudEventContextTenant
        public var client: Auth0.EventStreamCloudEventContextClient?
        public var connection: Auth0.EventStreamCloudEventContextConnection?
        public var request: Auth0.EventStreamCloudEventContextRequest?

        public init(
            tenant: Auth0.EventStreamCloudEventContextTenant,
            client: Auth0.EventStreamCloudEventContextClient? = nil,
            connection: Auth0.EventStreamCloudEventContextConnection? = nil,
            request: Auth0.EventStreamCloudEventContextRequest? = nil
        ) {
            self.tenant = tenant
            self.client = client
            self.connection = connection
            self.request = request
        }
    }
}
