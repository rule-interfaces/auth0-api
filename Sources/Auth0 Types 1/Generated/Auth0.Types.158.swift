public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CspPolicyReporting: Hashable, Sendable, JSON.Coded {
        public var reportUri: String?
        public var reportToGroup: String?

        public init(reportUri: String? = nil, reportToGroup: String? = nil) {
            self.reportUri = reportUri
            self.reportToGroup = reportToGroup
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CimdMappedPrivateKeyJwtCredential: Hashable, Sendable, JSON.Coded {
        public var credentialType: String
        public var kid: String
        public var alg: String
        @Rest
        public var additional: [String: JSON]

        public init(credentialType: String, kid: String, alg: String, additional: [String: JSON] = [:]) {
            self.credentialType = credentialType
            self.kid = kid
            self.alg = alg
            self.additional = additional
        }
    }
}
