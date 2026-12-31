public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserEffectivePermissionResponseContent: Hashable, Sendable, JSON.Coded {
        public var resourceServerIdentifier: String?
        public var permissionName: String?
        public var resourceServerName: String?
        public var description: String?
        public var sources: [Auth0.UserEffectivePermissionResponseContent.Sources]?

        public init(
            resourceServerIdentifier: String? = nil,
            permissionName: String? = nil,
            resourceServerName: String? = nil,
            description: String? = nil,
            sources: [Auth0.UserEffectivePermissionResponseContent.Sources]? = nil
        ) {
            self.resourceServerIdentifier = resourceServerIdentifier
            self.permissionName = permissionName
            self.resourceServerName = resourceServerName
            self.description = description
            self.sources = sources
        }
    }
}

extension Auth0.UserEffectivePermissionResponseContent.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "roles": .roles
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .roles: "roles"
        case .other(let value): value
        }
    }
}

extension Auth0.UserEffectivePermissionResponseContent {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case roles
        case other(String)
    }
}
