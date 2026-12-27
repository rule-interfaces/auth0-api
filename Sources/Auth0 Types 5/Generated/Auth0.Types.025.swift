public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListClientConnectionsResponseContent: Hashable, Sendable, JSON.Coded {
        public var connections: [Auth0.ConnectionForList]
        public var next: String?
        @Rest
        public var additional: [String: JSON]

        public init(connections: [Auth0.ConnectionForList], next: String? = nil, additional: [String: JSON] = [:]) {
            self.connections = connections
            self.next = next
            self.additional = additional
        }
    }
}
