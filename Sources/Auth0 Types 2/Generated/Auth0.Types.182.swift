public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshTokenDevice: Hashable, Sendable, JSON.Coded {
        public var initialIp: String?
        public var initialAsn: String?
        public var initialUserAgent: String?
        public var lastIp: String?
        public var lastAsn: String?
        public var lastUserAgent: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            initialIp: String? = nil,
            initialAsn: String? = nil,
            initialUserAgent: String? = nil,
            lastIp: String? = nil,
            lastAsn: String? = nil,
            lastUserAgent: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.initialIp = initialIp
            self.initialAsn = initialAsn
            self.initialUserAgent = initialUserAgent
            self.lastIp = lastIp
            self.lastAsn = lastAsn
            self.lastUserAgent = lastUserAgent
            self.additional = additional
        }
    }
}
