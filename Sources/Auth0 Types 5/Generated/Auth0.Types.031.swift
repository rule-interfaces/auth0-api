public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyCustomDomainResponseContent: Hashable, Sendable, JSON.Coded {
        public var customDomainId: String
        public var domain: String
        public var primary: Bool
        public var status: Auth0.VerifyCustomDomainResponseContent.Status
        public var type: Auth0.VerifyCustomDomainResponseContent.TypeValue
        public var cnameApiKey: String?
        public var originDomainName: String?
        public var verification: Auth0.DomainVerification?
        public var customClientIpHeader: String?
        public var tlsPolicy: String?
        public var domainMetadata: [String: String?]?
        public var certificate: Auth0.DomainCertificate?

        public init(
            customDomainId: String,
            domain: String,
            primary: Bool,
            status: Auth0.VerifyCustomDomainResponseContent.Status,
            type: Auth0.VerifyCustomDomainResponseContent.TypeValue,
            cnameApiKey: String? = nil,
            originDomainName: String? = nil,
            verification: Auth0.DomainVerification? = nil,
            customClientIpHeader: String? = nil,
            tlsPolicy: String? = nil,
            domainMetadata: [String: String?]? = nil,
            certificate: Auth0.DomainCertificate? = nil
        ) {
            self.customDomainId = customDomainId
            self.domain = domain
            self.primary = primary
            self.status = status
            self.type = type
            self.cnameApiKey = cnameApiKey
            self.originDomainName = originDomainName
            self.verification = verification
            self.customClientIpHeader = customClientIpHeader
            self.tlsPolicy = tlsPolicy
            self.domainMetadata = domainMetadata
            self.certificate = certificate
        }
    }
}

extension Auth0.VerifyCustomDomainResponseContent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending_verification": .pendingVerification
            case "ready": .ready
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingVerification: "pending_verification"
        case .ready: "ready"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Auth0.VerifyCustomDomainResponseContent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auth0_managed_certs": .auth0ManagedCerts
            case "self_managed_certs": .selfManagedCerts
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auth0ManagedCerts: "auth0_managed_certs"
        case .selfManagedCerts: "self_managed_certs"
        case .other(let value): value
        }
    }
}

extension Auth0.VerifyCustomDomainResponseContent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingVerification
        case ready
        case failed
        case other(String)
    }
}

extension Auth0.VerifyCustomDomainResponseContent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auth0ManagedCerts
        case selfManagedCerts
        case other(String)
    }
}
