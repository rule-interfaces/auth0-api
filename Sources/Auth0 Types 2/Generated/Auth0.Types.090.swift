public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServiceProfileSsoTicketDomainAliasesConfig: Hashable, Sendable, JSON.Coded {
        public var domainVerification: Auth0.SelfServiceProfileSsoTicketDomainAliasesConfig.DomainVerification
        public var pendingDomains: [String]?

        public init(domainVerification: Auth0.SelfServiceProfileSsoTicketDomainAliasesConfig.DomainVerification, pendingDomains: [String]? = nil) {
            self.domainVerification = domainVerification
            self.pendingDomains = pendingDomains
        }
    }
}

extension Auth0.SelfServiceProfileSsoTicketDomainAliasesConfig.DomainVerification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "optional": .optional
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .optional: "optional"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Auth0.SelfServiceProfileSsoTicketDomainAliasesConfig {
    public enum DomainVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case optional
        case required
        case other(String)
    }
}
