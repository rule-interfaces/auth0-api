public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCustomSigningKeysResponseContent: Hashable, Sendable, JSON.Coded {
        public var keys: [Auth0.CustomSigningKeyJWK]?

        public init(keys: [Auth0.CustomSigningKeyJWK]? = nil) {
            self.keys = keys
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetCustomSigningKeysResponseContent: Hashable, Sendable, JSON.Coded {
        public var keys: [Auth0.CustomSigningKeyJWK]?

        public init(keys: [Auth0.CustomSigningKeyJWK]? = nil) {
            self.keys = keys
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAllKeysNetworkAclsResponseContent: Hashable, Sendable, JSON.Coded {
        public var keys: [Auth0.NetworkAclKey]

        public init(keys: [Auth0.NetworkAclKey]) {
            self.keys = keys
        }
    }
}
