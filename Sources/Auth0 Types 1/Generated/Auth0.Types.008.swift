public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionUpdateCaptchaRecaptchaEnterprise: Hashable, Sendable, JSON.Coded {
        public var siteKey: String
        public var apiKey: String
        public var projectId: String

        public init(siteKey: String, apiKey: String, projectId: String) {
            self.siteKey = siteKey
            self.apiKey = apiKey
            self.projectId = projectId
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionUpdateCaptchaRecaptchaV2: Hashable, Sendable, JSON.Coded {
        public var siteKey: String
        public var secret: String

        public init(siteKey: String, secret: String) {
            self.siteKey = siteKey
            self.secret = secret
        }
    }
}
