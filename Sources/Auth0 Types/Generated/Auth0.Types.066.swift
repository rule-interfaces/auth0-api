public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResourceServersResponseContent: Hashable, Sendable, JSON.Coded {
        public var resourceServers: [Auth0.ResourceServerSearchResponse]
        public var next: String?

        public init(resourceServers: [Auth0.ResourceServerSearchResponse], next: String? = nil) {
            self.resourceServers = resourceServers
            self.next = next
        }
    }
}
