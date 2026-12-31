public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNetworkAclsOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var networkAcls: [Auth0.NetworkAclsResponseContent]?
        public var start: Double?
        public var limit: Double?
        public var total: Double?

        public init(networkAcls: [Auth0.NetworkAclsResponseContent]? = nil, start: Double? = nil, limit: Double? = nil, total: Double? = nil) {
            self.networkAcls = networkAcls
            self.start = start
            self.limit = limit
            self.total = total
        }
    }
}
