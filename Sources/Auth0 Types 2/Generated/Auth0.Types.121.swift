public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenVaultPrivilegedAccessGrant: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var scopes: [String]

        public init(connection: String, scopes: [String]) {
            self.connection = connection
            self.scopes = scopes
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenQuotaClientCredentials: Hashable, Sendable, JSON.Coded {
        public var enforce: Bool?
        public var perDay: Int64?
        public var perHour: Int64?

        public init(enforce: Bool? = nil, perDay: Int64? = nil, perHour: Int64? = nil) {
            self.enforce = enforce
            self.perDay = perDay
            self.perHour = perHour
        }
    }
}
