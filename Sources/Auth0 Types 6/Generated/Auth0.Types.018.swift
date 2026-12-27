public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConnectionProfilesPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var connectionProfiles: [Auth0.ConnectionProfile]?

        public init(next: String? = nil, connectionProfiles: [Auth0.ConnectionProfile]? = nil) {
            self.next = next
            self.connectionProfiles = connectionProfiles
        }
    }
}
