public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAculsOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var configs: [Auth0.ListAculsResponseContentItem]?
        public var start: Double?
        public var limit: Double?
        public var total: Double?

        public init(configs: [Auth0.ListAculsResponseContentItem]? = nil, start: Double? = nil, limit: Double? = nil, total: Double? = nil) {
            self.configs = configs
            self.start = start
            self.limit = limit
            self.total = total
        }
    }
}
