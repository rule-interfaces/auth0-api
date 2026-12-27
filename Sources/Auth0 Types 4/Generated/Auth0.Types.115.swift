public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEncryptionKeyOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Int64?
        public var limit: Int64?
        public var total: Int64?
        public var keys: [Auth0.EncryptionKey]?

        public init(start: Int64? = nil, limit: Int64? = nil, total: Int64? = nil, keys: [Auth0.EncryptionKey]? = nil) {
            self.start = start
            self.limit = limit
            self.total = total
            self.keys = keys
        }
    }
}
