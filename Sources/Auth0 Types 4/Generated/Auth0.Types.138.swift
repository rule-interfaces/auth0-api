public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServiceProfileSsoTicketConnectionOptions: Hashable, Sendable, JSON.Coded {
        public var iconUrl: String?
        public var domainAliases: [String]?
        public var idpinitiated: Auth0.SelfServiceProfileSsoTicketIdpInitiatedOptions?

        public init(iconUrl: String? = nil, domainAliases: [String]? = nil, idpinitiated: Auth0.SelfServiceProfileSsoTicketIdpInitiatedOptions? = nil) {
            self.iconUrl = iconUrl
            self.domainAliases = domainAliases
            self.idpinitiated = idpinitiated
        }
    }
}
