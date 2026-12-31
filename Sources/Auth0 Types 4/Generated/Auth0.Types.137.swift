public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRoleUsersPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var users: [Auth0.RoleUser]?

        public init(next: String? = nil, users: [Auth0.RoleUser]? = nil) {
            self.next = next
            self.users = users
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRulesOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Double?
        public var limit: Double?
        public var total: Double?
        public var rules: [Auth0.Rule]?

        public init(start: Double? = nil, limit: Double? = nil, total: Double? = nil, rules: [Auth0.Rule]? = nil) {
            self.start = start
            self.limit = limit
            self.total = total
            self.rules = rules
        }
    }
}
