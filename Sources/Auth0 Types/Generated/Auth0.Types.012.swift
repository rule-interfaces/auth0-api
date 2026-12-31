public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListClientsOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Double?
        public var limit: Double?
        public var total: Double?
        public var clients: [Auth0.Client]?

        public init(start: Double? = nil, limit: Double? = nil, total: Double? = nil, clients: [Auth0.Client]? = nil) {
            self.start = start
            self.limit = limit
            self.total = total
            self.clients = clients
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListClientsPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var clients: [Auth0.Client]?

        public init(next: String? = nil, clients: [Auth0.Client]? = nil) {
            self.next = next
            self.clients = clients
        }
    }
}
