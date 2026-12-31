public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateSigningKeysResponseContent: Hashable, Sendable, JSON.Coded {
        public var cert: String
        public var kid: String
        @Rest
        public var additional: [String: JSON]

        public init(cert: String, kid: String, additional: [String: JSON] = [:]) {
            self.cert = cert
            self.kid = kid
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokedSigningKeysResponseContent: Hashable, Sendable, JSON.Coded {
        public var cert: String
        public var kid: String
        @Rest
        public var additional: [String: JSON]

        public init(cert: String, kid: String, additional: [String: JSON] = [:]) {
            self.cert = cert
            self.kid = kid
            self.additional = additional
        }
    }
}
