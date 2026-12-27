public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUserGroupsPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var groups: [Auth0.UserGroupsResponseSchema]
        public var next: String?
        public var start: Double?
        public var limit: Double?
        public var total: Double?

        public init(groups: [Auth0.UserGroupsResponseSchema], next: String? = nil, start: Double? = nil, limit: Double? = nil, total: Double? = nil) {
            self.groups = groups
            self.next = next
            self.start = start
            self.limit = limit
            self.total = total
        }
    }
}
