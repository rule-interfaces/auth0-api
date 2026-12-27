public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociateOrganizationClientGrantResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var clientId: String?
        public var audience: String?
        public var scope: [String]?
        public var organizationUsage: Auth0.AssociateOrganizationClientGrantResponseContent.OrganizationUsage?
        public var allowAnyOrganization: Bool?

        public init(
            id: String? = nil,
            clientId: String? = nil,
            audience: String? = nil,
            scope: [String]? = nil,
            organizationUsage: Auth0.AssociateOrganizationClientGrantResponseContent.OrganizationUsage? = nil,
            allowAnyOrganization: Bool? = nil
        ) {
            self.id = id
            self.clientId = clientId
            self.audience = audience
            self.scope = scope
            self.organizationUsage = organizationUsage
            self.allowAnyOrganization = allowAnyOrganization
        }
    }
}

extension Auth0.AssociateOrganizationClientGrantResponseContent.OrganizationUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "allow": .allow
            case "require": .require
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .allow: "allow"
        case .require: "require"
        case .other(let value): value
        }
    }
}

extension Auth0.AssociateOrganizationClientGrantResponseContent {
    public enum OrganizationUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case allow
        case require
        case other(String)
    }
}
