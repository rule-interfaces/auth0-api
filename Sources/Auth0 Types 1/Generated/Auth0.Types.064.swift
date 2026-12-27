public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptchaPolicyActionFriendlyCaptchaInput: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?
        public var secret: String?

        public init(siteKey: String? = nil, secret: String? = nil) {
            self.siteKey = siteKey
            self.secret = secret
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptchaPolicyActionArkoseInput: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?
        public var secret: String?
        public var clientSubdomain: String?
        public var verifySubdomain: String?
        public var failOpen: Bool?

        public init(siteKey: String? = nil, secret: String? = nil, clientSubdomain: String? = nil, verifySubdomain: String? = nil, failOpen: Bool? = nil) {
            self.siteKey = siteKey
            self.secret = secret
            self.clientSubdomain = clientSubdomain
            self.verifySubdomain = verifySubdomain
            self.failOpen = failOpen
        }
    }
}
