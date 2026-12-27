public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionCaptchaArkoseResponseContent: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?
        public var failOpen: Bool?
        public var clientSubdomain: String?
        public var verifySubdomain: String?
        @Rest
        public var additional: [String: JSON]

        public init(siteKey: String? = nil, failOpen: Bool? = nil, clientSubdomain: String? = nil, verifySubdomain: String? = nil, additional: [String: JSON] = [:]) {
            self.siteKey = siteKey
            self.failOpen = failOpen
            self.clientSubdomain = clientSubdomain
            self.verifySubdomain = verifySubdomain
            self.additional = additional
        }
    }
}
