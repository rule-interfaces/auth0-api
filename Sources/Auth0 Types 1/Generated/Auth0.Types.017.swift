public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientEncryptionKey: Hashable, Sendable, JSON.Coded {
        public var pub: String?
        public var cert: String?
        public var subject: String?
        @Rest
        public var additional: [String: JSON]

        public init(pub: String? = nil, cert: String? = nil, subject: String? = nil, additional: [String: JSON] = [:]) {
            self.pub = pub
            self.cert = cert
            self.subject = subject
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientDefaultOrganization: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var flows: [String]

        public init(organizationId: String, flows: [String]) {
            self.organizationId = organizationId
            self.flows = flows
        }
    }
}
