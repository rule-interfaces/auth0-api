public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenQuotaConfiguration: Hashable, Sendable, JSON.Coded {
        public var clientCredentials: Auth0.TokenQuotaClientCredentials
        @Rest
        public var additional: [String: JSON]

        public init(clientCredentials: Auth0.TokenQuotaClientCredentials, additional: [String: JSON] = [:]) {
            self.clientCredentials = clientCredentials
            self.additional = additional
        }
    }
}
