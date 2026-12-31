public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAttributeProfileStrategyOverridesMapping: Hashable, Sendable, JSON.Coded {
        public var oidcMapping: Auth0.UserAttributeProfileOidcMapping?
        public var samlMapping: [String]?
        public var scimMapping: String?

        public init(oidcMapping: Auth0.UserAttributeProfileOidcMapping? = nil, samlMapping: [String]? = nil, scimMapping: String? = nil) {
            self.oidcMapping = oidcMapping
            self.samlMapping = samlMapping
            self.scimMapping = scimMapping
        }
    }
}
