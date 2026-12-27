public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionCaptchaAuthChallengeRequest: Hashable, Sendable, JSON.Coded {
        public var failOpen: Bool

        public init(failOpen: Bool) {
            self.failOpen = failOpen
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionUpdateCaptchaHcaptcha: Hashable, Sendable, JSON.Coded {
        public var siteKey: String
        public var secret: String

        public init(siteKey: String, secret: String) {
            self.siteKey = siteKey
            self.secret = secret
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionUpdateCaptchaFriendlyCaptcha: Hashable, Sendable, JSON.Coded {
        public var siteKey: String
        public var secret: String

        public init(siteKey: String, secret: String) {
            self.siteKey = siteKey
            self.secret = secret
        }
    }
}
