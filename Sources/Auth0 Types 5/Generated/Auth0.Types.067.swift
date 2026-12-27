public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAttributeProfileUserId: Hashable, Sendable, JSON.Coded {
        public var oidcMapping: String?
        public var samlMapping: [String]?
        public var scimMapping: String?
        public var strategyOverrides: Auth0.UserAttributeProfileStrategyOverridesUserId?

        public init(oidcMapping: String? = nil, samlMapping: [String]? = nil, scimMapping: String? = nil, strategyOverrides: Auth0.UserAttributeProfileStrategyOverridesUserId? = nil) {
            self.oidcMapping = oidcMapping
            self.samlMapping = samlMapping
            self.scimMapping = scimMapping
            self.strategyOverrides = strategyOverrides
        }
    }
}
