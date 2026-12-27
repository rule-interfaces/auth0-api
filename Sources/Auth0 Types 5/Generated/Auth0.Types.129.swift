public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrganizationConnectionsOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Double?
        public var limit: Double?
        public var total: Double?
        public var enabledConnections: [Auth0.OrganizationConnection]?

        public init(start: Double? = nil, limit: Double? = nil, total: Double? = nil, enabledConnections: [Auth0.OrganizationConnection]? = nil) {
            self.start = start
            self.limit = limit
            self.total = total
            self.enabledConnections = enabledConnections
        }
    }
}
