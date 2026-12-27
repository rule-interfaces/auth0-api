public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainCertificate: Hashable, Sendable, JSON.Coded {
        public var status: Auth0.DomainCertificate.Status?
        public var errorMsg: String?
        public var certificateAuthority: Auth0.DomainCertificate.CertificateAuthority?
        public var renewsBefore: String?

        public init(status: Auth0.DomainCertificate.Status? = nil, errorMsg: String? = nil, certificateAuthority: Auth0.DomainCertificate.CertificateAuthority? = nil, renewsBefore: String? = nil) {
            self.status = status
            self.errorMsg = errorMsg
            self.certificateAuthority = certificateAuthority
            self.renewsBefore = renewsBefore
        }
    }
}

extension Auth0.DomainCertificate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "provisioning": .provisioning
            case "provisioning_failed": .provisioningFailed
            case "provisioned": .provisioned
            case "renewing_failed": .renewingFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioning: "provisioning"
        case .provisioningFailed: "provisioning_failed"
        case .provisioned: "provisioned"
        case .renewingFailed: "renewing_failed"
        case .other(let value): value
        }
    }
}

extension Auth0.DomainCertificate.CertificateAuthority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "letsencrypt": .letsencrypt
            case "googletrust": .googletrust
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .letsencrypt: "letsencrypt"
        case .googletrust: "googletrust"
        case .other(let value): value
        }
    }
}

extension Auth0.DomainCertificate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case provisioningFailed
        case provisioned
        case renewingFailed
        case other(String)
    }
}

extension Auth0.DomainCertificate {
    public enum CertificateAuthority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case letsencrypt
        case googletrust
        case other(String)
    }
}
