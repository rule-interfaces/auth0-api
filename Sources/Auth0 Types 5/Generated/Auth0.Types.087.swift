public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConnectionsCheckpointPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var connections: [Auth0.ConnectionForList]?

        public init(next: String? = nil, connections: [Auth0.ConnectionForList]? = nil) {
            self.next = next
            self.connections = connections
        }
    }
}
