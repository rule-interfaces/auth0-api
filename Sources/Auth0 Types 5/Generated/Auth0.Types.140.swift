public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserAuthenticationMethodsOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Double?
        public var limit: Double?
        public var total: Double?
        public var authenticators: [Auth0.UserAuthenticationMethod]?

        public init(start: Double? = nil, limit: Double? = nil, total: Double? = nil, authenticators: [Auth0.UserAuthenticationMethod]? = nil) {
            self.start = start
            self.limit = limit
            self.total = total
            self.authenticators = authenticators
        }
    }
}
