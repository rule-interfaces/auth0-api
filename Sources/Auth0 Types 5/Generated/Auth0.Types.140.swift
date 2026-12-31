public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserListLogOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Double?
        public var limit: Double?
        public var length: Double?
        public var total: Double?
        public var logs: [Auth0.Log]?

        public init(start: Double? = nil, limit: Double? = nil, length: Double? = nil, total: Double? = nil, logs: [Auth0.Log]? = nil) {
            self.start = start
            self.limit = limit
            self.length = length
            self.total = total
            self.logs = logs
        }
    }
}
