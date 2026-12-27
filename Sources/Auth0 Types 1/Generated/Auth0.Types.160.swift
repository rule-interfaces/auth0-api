public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventContextConnection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var strategy: String

        public init(id: String, name: String, strategy: String) {
            self.id = id
            self.name = name
            self.strategy = strategy
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventContextTenant: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
