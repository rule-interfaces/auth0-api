public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionCaptchaAuthChallengeResponseContent: Hashable, Sendable, JSON.Coded {
        public var failOpen: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(failOpen: Bool? = nil, additional: [String: JSON] = [:]) {
            self.failOpen = failOpen
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionCaptchaHcaptchaResponseContent: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?
        @Rest
        public var additional: [String: JSON]

        public init(siteKey: String? = nil, additional: [String: JSON] = [:]) {
            self.siteKey = siteKey
            self.additional = additional
        }
    }
}
