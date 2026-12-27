public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptchaPolicyActionRecaptchaEnterpriseInput: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?
        public var projectId: String?
        public var apiKey: String?

        public init(siteKey: String? = nil, projectId: String? = nil, apiKey: String? = nil) {
            self.siteKey = siteKey
            self.projectId = projectId
            self.apiKey = apiKey
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptchaPolicyActionHcaptchaInput: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?
        public var secret: String?

        public init(siteKey: String? = nil, secret: String? = nil) {
            self.siteKey = siteKey
            self.secret = secret
        }
    }
}
