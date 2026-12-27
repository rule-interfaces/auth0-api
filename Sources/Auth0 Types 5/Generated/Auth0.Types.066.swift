public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultTokenQuota: Hashable, Sendable, JSON.Coded {
        public var clients: Auth0.TokenQuotaConfiguration?
        public var organizations: Auth0.TokenQuotaConfiguration?

        public init(clients: Auth0.TokenQuotaConfiguration? = nil, organizations: Auth0.TokenQuotaConfiguration? = nil) {
            self.clients = clients
            self.organizations = organizations
        }
    }
}
