public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListActionsPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var total: Double?
        public var page: Double?
        public var perPage: Double?
        public var actions: [Auth0.Action]?

        public init(total: Double? = nil, page: Double? = nil, perPage: Double? = nil, actions: [Auth0.Action]? = nil) {
            self.total = total
            self.page = page
            self.perPage = perPage
            self.actions = actions
        }
    }
}
