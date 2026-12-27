public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSigningKeysResponseContent: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var cert: String
        public var fingerprint: String
        public var thumbprint: String
        public var pkcs7: String?
        public var current: Bool?
        public var next: Bool?
        public var previous: Bool?
        public var currentSince: Auth0.SigningKeysDate?
        public var currentUntil: Auth0.SigningKeysDate?
        public var revoked: Bool?
        public var revokedAt: Auth0.SigningKeysDate?

        public init(
            kid: String,
            cert: String,
            fingerprint: String,
            thumbprint: String,
            pkcs7: String? = nil,
            current: Bool? = nil,
            next: Bool? = nil,
            previous: Bool? = nil,
            currentSince: Auth0.SigningKeysDate? = nil,
            currentUntil: Auth0.SigningKeysDate? = nil,
            revoked: Bool? = nil,
            revokedAt: Auth0.SigningKeysDate? = nil
        ) {
            self.kid = kid
            self.cert = cert
            self.fingerprint = fingerprint
            self.thumbprint = thumbprint
            self.pkcs7 = pkcs7
            self.current = current
            self.next = next
            self.previous = previous
            self.currentSince = currentSince
            self.currentUntil = currentUntil
            self.revoked = revoked
            self.revokedAt = revokedAt
        }
    }
}
