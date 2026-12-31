public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormRouterConfig: Hashable, Sendable, JSON.Coded {
        public var rules: [Auth0.FormRouterRule]?
        public var fallback: Auth0.FormNodePointer?

        public init(rules: [Auth0.FormRouterRule]? = nil, fallback: Auth0.FormNodePointer? = nil) {
            self.rules = rules
            self.fallback = fallback
        }
    }
}
