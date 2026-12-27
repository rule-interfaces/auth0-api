public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionDeviceMetadata: Hashable, Sendable, JSON.Coded {
        public var initialUserAgent: String?
        public var initialIp: String?
        public var initialAsn: String?
        public var lastUserAgent: String?
        public var lastIp: String?
        public var lastAsn: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            initialUserAgent: String? = nil,
            initialIp: String? = nil,
            initialAsn: String? = nil,
            lastUserAgent: String? = nil,
            lastIp: String? = nil,
            lastAsn: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.initialUserAgent = initialUserAgent
            self.initialIp = initialIp
            self.initialAsn = initialAsn
            self.lastUserAgent = lastUserAgent
            self.lastIp = lastIp
            self.lastAsn = lastAsn
            self.additional = additional
        }
    }
}
