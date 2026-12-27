public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CimdMappedClientAuthenticationMethods: Hashable, Sendable, JSON.Coded {
        public var privateKeyJwt: Auth0.CimdMappedClientAuthenticationMethodsPrivateKeyJwt?
        @Rest
        public var additional: [String: JSON]

        public init(privateKeyJwt: Auth0.CimdMappedClientAuthenticationMethodsPrivateKeyJwt? = nil, additional: [String: JSON] = [:]) {
            self.privateKeyJwt = privateKeyJwt
            self.additional = additional
        }
    }
}
