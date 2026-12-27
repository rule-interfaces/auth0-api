public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceServerAccessTokenClaimsMapping: Hashable, Sendable, JSON.Coded {
        public var customClaims: [Auth0.ResourceServerAccessTokenCustomClaimsMappingRule]?

        public init(customClaims: [Auth0.ResourceServerAccessTokenCustomClaimsMappingRule]? = nil) {
            self.customClaims = customClaims
        }
    }
}
