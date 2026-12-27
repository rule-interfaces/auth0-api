public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonEchoSign: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        @Rest
        public var additional: [String: JSON]

        public init(domain: String? = nil, additional: [String: JSON] = [:]) {
            self.domain = domain
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonEgnyte: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        @Rest
        public var additional: [String: JSON]

        public init(domain: String? = nil, additional: [String: JSON] = [:]) {
            self.domain = domain
            self.additional = additional
        }
    }
}
