public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListClientGrantPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var clientGrants: [Auth0.ClientGrantResponseContent]?

        public init(next: String? = nil, clientGrants: [Auth0.ClientGrantResponseContent]? = nil) {
            self.next = next
            self.clientGrants = clientGrants
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenQuota: Hashable, Sendable, JSON.Coded {
        public var clientCredentials: Auth0.TokenQuotaClientCredentials

        public init(clientCredentials: Auth0.TokenQuotaClientCredentials) {
            self.clientCredentials = clientCredentials
        }
    }
}
