public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActionModuleActionsResponseContent: Hashable, Sendable, JSON.Coded {
        public var actions: [Auth0.ActionModuleAction]?
        public var total: Int64?
        public var page: Int64?
        public var perPage: Int64?

        public init(actions: [Auth0.ActionModuleAction]? = nil, total: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.actions = actions
            self.total = total
            self.page = page
            self.perPage = perPage
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListActionBindingsPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var total: Double?
        public var page: Double?
        public var perPage: Double?
        public var bindings: [Auth0.ActionBinding]?

        public init(total: Double? = nil, page: Double? = nil, perPage: Double? = nil, bindings: [Auth0.ActionBinding]? = nil) {
            self.total = total
            self.page = page
            self.perPage = perPage
            self.bindings = bindings
        }
    }
}
