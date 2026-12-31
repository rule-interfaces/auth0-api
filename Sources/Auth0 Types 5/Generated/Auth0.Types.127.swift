public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrganizationAllConnectionsOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Double?
        public var limit: Double?
        public var total: Double?
        public var connections: [Auth0.OrganizationAllConnectionPost]?

        public init(start: Double? = nil, limit: Double? = nil, total: Double? = nil, connections: [Auth0.OrganizationAllConnectionPost]? = nil) {
            self.start = start
            self.limit = limit
            self.total = total
            self.connections = connections
        }
    }
}
