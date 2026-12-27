public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListActionVersionsPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var total: Double?
        public var page: Double?
        public var perPage: Double?
        public var versions: [Auth0.ActionVersion]?

        public init(total: Double? = nil, page: Double? = nil, perPage: Double? = nil, versions: [Auth0.ActionVersion]? = nil) {
            self.total = total
            self.page = page
            self.perPage = perPage
            self.versions = versions
        }
    }
}
