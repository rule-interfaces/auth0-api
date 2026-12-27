public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyClientAccessConfig: Hashable, Sendable, JSON.Coded {
        public var allowConfiguration: Bool

        public init(allowConfiguration: Bool) {
            self.allowConfiguration = allowConfiguration
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServiceProfileSsoTicketEnabledFeatures: Hashable, Sendable, JSON.Coded {
        public var sso: Bool?
        public var domainVerification: Bool?
        public var provisioning: Bool?

        public init(sso: Bool? = nil, domainVerification: Bool? = nil, provisioning: Bool? = nil) {
            self.sso = sso
            self.domainVerification = domainVerification
            self.provisioning = provisioning
        }
    }
}
