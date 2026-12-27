public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailProviderCredentials: Hashable, Sendable, JSON.Coded {
        public var apiUser: String?
        public var region: String?
        public var smtpHost: String?
        public var smtpPort: Int64?
        public var smtpUser: String?

        public init(apiUser: String? = nil, region: String? = nil, smtpHost: String? = nil, smtpPort: Int64? = nil, smtpUser: String? = nil) {
            self.apiUser = apiUser
            self.region = region
            self.smtpHost = smtpHost
            self.smtpPort = smtpPort
            self.smtpUser = smtpUser
        }
    }
}
