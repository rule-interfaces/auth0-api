public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobSummary: Hashable, Sendable, JSON.Coded {
        public var failed: Int64?
        public var updated: Int64?
        public var inserted: Int64?
        public var total: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(failed: Int64? = nil, updated: Int64? = nil, inserted: Int64? = nil, total: Int64? = nil, additional: [String: JSON] = [:]) {
            self.failed = failed
            self.updated = updated
            self.inserted = inserted
            self.total = total
            self.additional = additional
        }
    }
}
