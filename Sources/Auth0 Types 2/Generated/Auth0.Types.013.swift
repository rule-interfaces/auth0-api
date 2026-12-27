public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateClientGrantResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var clientId: String?
        public var audience: String?
        public var scope: [String]?
        public var organizationUsage: Auth0.UpdateClientGrantResponseContent.OrganizationUsage?
        public var allowAnyOrganization: Bool?
        public var defaultFor: String?
        public var isSystem: Bool?
        public var subjectType: Auth0.UpdateClientGrantResponseContent.SubjectType?
        public var authorizationDetailsTypes: [String]?
        public var allowAllScopes: Bool?

        public init(
            id: String? = nil,
            clientId: String? = nil,
            audience: String? = nil,
            scope: [String]? = nil,
            organizationUsage: Auth0.UpdateClientGrantResponseContent.OrganizationUsage? = nil,
            allowAnyOrganization: Bool? = nil,
            defaultFor: String? = nil,
            isSystem: Bool? = nil,
            subjectType: Auth0.UpdateClientGrantResponseContent.SubjectType? = nil,
            authorizationDetailsTypes: [String]? = nil,
            allowAllScopes: Bool? = nil
        ) {
            self.id = id
            self.clientId = clientId
            self.audience = audience
            self.scope = scope
            self.organizationUsage = organizationUsage
            self.allowAnyOrganization = allowAnyOrganization
            self.defaultFor = defaultFor
            self.isSystem = isSystem
            self.subjectType = subjectType
            self.authorizationDetailsTypes = authorizationDetailsTypes
            self.allowAllScopes = allowAllScopes
        }
    }
}

extension Auth0.UpdateClientGrantResponseContent.OrganizationUsage {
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

extension Auth0.UpdateClientGrantResponseContent.SubjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client": .client
            case "user": .user
            case "anonymous_user": .anonymousUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "client"
        case .user: "user"
        case .anonymousUser: "anonymous_user"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateClientGrantResponseContent {
    public enum OrganizationUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case allow
        case require
        case other(String)
    }
}

extension Auth0.UpdateClientGrantResponseContent {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case user
        case anonymousUser
        case other(String)
    }
}
