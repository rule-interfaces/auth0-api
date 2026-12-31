public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAttributeProfileUserAttributeAdditionalProperties: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var label: String
        public var profileRequired: Bool
        public var auth0Mapping: String
        public var oidcMapping: Auth0.UserAttributeProfileOidcMapping?
        public var samlMapping: [String]?
        public var scimMapping: String?
        public var strategyOverrides: Auth0.UserAttributeProfileStrategyOverrides?

        @inline(never)
        public init(
            description: String,
            label: String,
            profileRequired: Bool,
            auth0Mapping: String,
            oidcMapping: Auth0.UserAttributeProfileOidcMapping? = nil,
            samlMapping: [String]? = nil,
            scimMapping: String? = nil,
            strategyOverrides: Auth0.UserAttributeProfileStrategyOverrides? = nil
        ) {
            self.description = description
            self.label = label
            self.profileRequired = profileRequired
            self.auth0Mapping = auth0Mapping
            self.oidcMapping = oidcMapping
            self.samlMapping = samlMapping
            self.scimMapping = scimMapping
            self.strategyOverrides = strategyOverrides
        }
    }
}
