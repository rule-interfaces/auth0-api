public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSigningKey: Hashable, Sendable, JSON.Coded {
        public var pkcs7: String?
        public var cert: String?
        public var subject: String?
        @Rest
        public var additional: [String: JSON]

        public init(pkcs7: String? = nil, cert: String? = nil, subject: String? = nil, additional: [String: JSON] = [:]) {
            self.pkcs7 = pkcs7
            self.cert = cert
            self.subject = subject
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnonymousSessions: Hashable, Sendable, JSON.Coded {
        public var active: Bool

        public init(active: Bool) {
            self.active = active
        }
    }
}
