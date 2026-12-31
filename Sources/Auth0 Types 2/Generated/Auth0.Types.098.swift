public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantOIDCLogoutSettings: Hashable, Sendable, JSON.Coded {
        public var rpLogoutEndSessionEndpointDiscovery: Bool?

        public init(rpLogoutEndSessionEndpointDiscovery: Bool? = nil) {
            self.rpLogoutEndSessionEndpointDiscovery = rpLogoutEndSessionEndpointDiscovery
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantSettingsMTLS: Hashable, Sendable, JSON.Coded {
        public var enableEndpointAliases: Bool?

        public init(enableEndpointAliases: Bool? = nil) {
            self.enableEndpointAliases = enableEndpointAliases
        }
    }
}
