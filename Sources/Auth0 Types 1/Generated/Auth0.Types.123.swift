public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionProfileProvisioningScimTokens: Hashable, Sendable, JSON.Coded {
        public var scopes: [Auth0.ConnectionProfileProvisioningScimTokens.Scopes]
        public var defaultExpiry: Int64?
        public var maxAllowedExpiry: Int64?

        public init(scopes: [Auth0.ConnectionProfileProvisioningScimTokens.Scopes], defaultExpiry: Int64? = nil, maxAllowedExpiry: Int64? = nil) {
            self.scopes = scopes
            self.defaultExpiry = defaultExpiry
            self.maxAllowedExpiry = maxAllowedExpiry
        }
    }
}

extension Auth0.ConnectionProfileProvisioningScimTokens.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "get:users": .getUsers
            case "post:users": .postUsers
            case "patch:users": .patchUsers
            case "delete:users": .deleteUsers
            case "put:users": .putUsers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .getUsers: "get:users"
        case .postUsers: "post:users"
        case .patchUsers: "patch:users"
        case .deleteUsers: "delete:users"
        case .putUsers: "put:users"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionProfileProvisioningScimTokens {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getUsers
        case postUsers
        case patchUsers
        case deleteUsers
        case putUsers
        case other(String)
    }
}
