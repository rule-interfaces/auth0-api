public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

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
