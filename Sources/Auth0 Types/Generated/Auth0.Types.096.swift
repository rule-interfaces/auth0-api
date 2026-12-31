public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListClientGrantOrganizationsOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Double?
        public var limit: Double?
        public var total: Double?
        public var organizations: [Auth0.Organization]?

        public init(start: Double? = nil, limit: Double? = nil, total: Double? = nil, organizations: [Auth0.Organization]? = nil) {
            self.start = start
            self.limit = limit
            self.total = total
            self.organizations = organizations
        }
    }
}
