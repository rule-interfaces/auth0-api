public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionCaptchaPolicyMatch: Hashable, Sendable, JSON.Coded {
        public var auth0Managed: [String]?
        public var geoCountryCodes: [String]?

        public init(auth0Managed: [String]? = nil, geoCountryCodes: [String]? = nil) {
            self.auth0Managed = auth0Managed
            self.geoCountryCodes = geoCountryCodes
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionUpdateCaptchaArkose: Hashable, Sendable, JSON.Coded {
        public var siteKey: String
        public var secret: String
        public var clientSubdomain: String?
        public var verifySubdomain: String?
        public var failOpen: Bool?

        public init(siteKey: String, secret: String, clientSubdomain: String? = nil, verifySubdomain: String? = nil, failOpen: Bool? = nil) {
            self.siteKey = siteKey
            self.secret = secret
            self.clientSubdomain = clientSubdomain
            self.verifySubdomain = verifySubdomain
            self.failOpen = failOpen
        }
    }
}
