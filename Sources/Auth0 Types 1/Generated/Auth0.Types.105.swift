public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPasswordDictionaryOptions: Hashable, Sendable, JSON.Coded {
        public var enable: Bool
        public var dictionary: [String]?

        public init(enable: Bool, dictionary: [String]? = nil) {
            self.enable = enable
            self.dictionary = dictionary
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionGatewayAuthentication: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var audience: String
        public var secret: String
        public var subject: String?
        public var secretBase64Encoded: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(method: String, audience: String, secret: String, subject: String? = nil, secretBase64Encoded: Bool? = nil, additional: [String: JSON] = [:]) {
            self.method = method
            self.audience = audience
            self.secret = secret
            self.subject = subject
            self.secretBase64Encoded = secretBase64Encoded
            self.additional = additional
        }
    }
}
