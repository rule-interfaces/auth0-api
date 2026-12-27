public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRolePermissionsOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Double?
        public var limit: Double?
        public var total: Double?
        public var permissions: [Auth0.PermissionsResponsePayload]?

        public init(start: Double? = nil, limit: Double? = nil, total: Double? = nil, permissions: [Auth0.PermissionsResponsePayload]? = nil) {
            self.start = start
            self.limit = limit
            self.total = total
            self.permissions = permissions
        }
    }
}
