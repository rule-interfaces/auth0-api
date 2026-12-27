import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonZendesk: Hashable, Sendable, JSON.Coded {
        @Named("accountName")
        public var accountName: String?
        @Rest
        public var additional: [String: JSON]

        public init(accountName: String? = nil, additional: [String: JSON] = [:]) {
            self.accountName = accountName
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonZoom: Hashable, Sendable, JSON.Coded {
        public var account: String?
        @Rest
        public var additional: [String: JSON]

        public init(account: String? = nil, additional: [String: JSON] = [:]) {
            self.account = account
            self.additional = additional
        }
    }
}
