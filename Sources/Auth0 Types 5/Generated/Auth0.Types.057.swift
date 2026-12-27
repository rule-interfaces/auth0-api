public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceServerAccessToken: Hashable, Sendable, JSON.Coded {
        public var claimsMapping: Auth0.ResourceServerAccessTokenClaimsMapping?

        public init(claimsMapping: Auth0.ResourceServerAccessTokenClaimsMapping? = nil) {
            self.claimsMapping = claimsMapping
        }
    }
}
