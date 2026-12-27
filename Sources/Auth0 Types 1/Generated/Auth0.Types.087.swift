public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonNewRelic: Hashable, Sendable, JSON.Coded {
        public var account: String?
        @Rest
        public var additional: [String: JSON]

        public init(account: String? = nil, additional: [String: JSON] = [:]) {
            self.account = account
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonOffice365: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        public var connection: String?
        @Rest
        public var additional: [String: JSON]

        public init(domain: String? = nil, connection: String? = nil, additional: [String: JSON] = [:]) {
            self.domain = domain
            self.connection = connection
            self.additional = additional
        }
    }
}
