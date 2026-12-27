public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActionModuleVersionsResponseContent: Hashable, Sendable, JSON.Coded {
        public var versions: [Auth0.ActionModuleVersion]?
        public var total: Int64?
        public var page: Int64?
        public var perPage: Int64?

        public init(versions: [Auth0.ActionModuleVersion]? = nil, total: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.versions = versions
            self.total = total
            self.page = page
            self.perPage = perPage
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActionModulesResponseContent: Hashable, Sendable, JSON.Coded {
        public var modules: [Auth0.ActionModuleListItem]?
        public var total: Int64?
        public var page: Int64?
        public var perPage: Int64?

        public init(modules: [Auth0.ActionModuleListItem]? = nil, total: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.modules = modules
            self.total = total
            self.page = page
            self.perPage = perPage
        }
    }
}
