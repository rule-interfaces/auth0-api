public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionCaptchaFriendlyCaptchaResponseContent: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?
        @Rest
        public var additional: [String: JSON]

        public init(siteKey: String? = nil, additional: [String: JSON] = [:]) {
            self.siteKey = siteKey
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionCaptchaRecaptchaEnterpriseResponseContent: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?
        public var projectId: String?
        @Rest
        public var additional: [String: JSON]

        public init(siteKey: String? = nil, projectId: String? = nil, additional: [String: JSON] = [:]) {
            self.siteKey = siteKey
            self.projectId = projectId
            self.additional = additional
        }
    }
}
