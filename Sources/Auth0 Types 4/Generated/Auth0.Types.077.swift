public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServiceProfileSsoTicketProvisioningConfig: Hashable, Sendable, JSON.Coded {
        public var scopes: [Auth0.SelfServiceProfileSsoTicketProvisioningConfig.Scopes]?
        public var googleWorkspace: Auth0.SelfServiceProfileSsoTicketGoogleWorkspaceConfig?
        public var tokenLifetime: Int64?

        public init(
            scopes: [Auth0.SelfServiceProfileSsoTicketProvisioningConfig.Scopes]? = nil,
            googleWorkspace: Auth0.SelfServiceProfileSsoTicketGoogleWorkspaceConfig? = nil,
            tokenLifetime: Int64? = nil
        ) {
            self.scopes = scopes
            self.googleWorkspace = googleWorkspace
            self.tokenLifetime = tokenLifetime
        }
    }
}

extension Auth0.SelfServiceProfileSsoTicketProvisioningConfig.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "get:users": .getUsers
            case "post:users": .postUsers
            case "put:users": .putUsers
            case "patch:users": .patchUsers
            case "delete:users": .deleteUsers
            case "get:groups": .getGroups
            case "post:groups": .postGroups
            case "put:groups": .putGroups
            case "patch:groups": .patchGroups
            case "delete:groups": .deleteGroups
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .getUsers: "get:users"
        case .postUsers: "post:users"
        case .putUsers: "put:users"
        case .patchUsers: "patch:users"
        case .deleteUsers: "delete:users"
        case .getGroups: "get:groups"
        case .postGroups: "post:groups"
        case .putGroups: "put:groups"
        case .patchGroups: "patch:groups"
        case .deleteGroups: "delete:groups"
        case .other(let value): value
        }
    }
}

extension Auth0.SelfServiceProfileSsoTicketProvisioningConfig {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getUsers
        case postUsers
        case putUsers
        case patchUsers
        case deleteUsers
        case getGroups
        case postGroups
        case putGroups
        case patchGroups
        case deleteGroups
        case other(String)
    }
}
