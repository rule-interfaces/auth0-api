public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRolesCheckpointPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var roles: [Auth0.Role]?

        public init(next: String? = nil, roles: [Auth0.Role]? = nil) {
            self.next = next
            self.roles = roles
        }
    }
}
