public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationClientMetadata: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var appType: String?
        public var logoUri: String?
        public var isFirstParty: Bool?
        public var grantTypes: [String]?
        public var organizationUsage: Auth0.OrganizationClientMetadata.OrganizationUsage?

        public init(
            name: String? = nil,
            appType: String? = nil,
            logoUri: String? = nil,
            isFirstParty: Bool? = nil,
            grantTypes: [String]? = nil,
            organizationUsage: Auth0.OrganizationClientMetadata.OrganizationUsage? = nil
        ) {
            self.name = name
            self.appType = appType
            self.logoUri = logoUri
            self.isFirstParty = isFirstParty
            self.grantTypes = grantTypes
            self.organizationUsage = organizationUsage
        }
    }
}

extension Auth0.OrganizationClientMetadata.OrganizationUsage {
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

extension Auth0.OrganizationClientMetadata {
    public enum OrganizationUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case allow
        case require
        case other(String)
    }
}
