public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptchaPolicyActionRecaptchaV2: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?

        public init(siteKey: String? = nil) {
            self.siteKey = siteKey
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptchaPolicyActionRecaptchaEnterprise: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?
        public var projectId: String?

        public init(siteKey: String? = nil, projectId: String? = nil) {
            self.siteKey = siteKey
            self.projectId = projectId
        }
    }
}
