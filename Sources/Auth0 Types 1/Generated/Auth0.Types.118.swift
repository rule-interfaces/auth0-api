public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptchaPolicyActionHcaptcha: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?

        public init(siteKey: String? = nil) {
            self.siteKey = siteKey
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptchaPolicyActionFriendlyCaptcha: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?

        public init(siteKey: String? = nil) {
            self.siteKey = siteKey
        }
    }
}
