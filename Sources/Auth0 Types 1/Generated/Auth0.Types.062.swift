public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptchaPolicyActionAuthChallenge: Hashable, Sendable, JSON.Coded {
        public var failOpen: Bool?

        public init(failOpen: Bool? = nil) {
            self.failOpen = failOpen
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptchaPolicyActionRecaptchaV2Input: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?
        public var secret: String?

        public init(siteKey: String? = nil, secret: String? = nil) {
            self.siteKey = siteKey
            self.secret = secret
        }
    }
}
