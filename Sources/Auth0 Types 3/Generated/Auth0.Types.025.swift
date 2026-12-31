public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRoleResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var type: Auth0.CreateRoleResponseContent.TypeValue?
        public var ownerId: Auth0.RoleOwnerId?

        public init(id: String? = nil, name: String? = nil, description: String? = nil, type: Auth0.CreateRoleResponseContent.TypeValue? = nil, ownerId: Auth0.RoleOwnerId? = nil) {
            self.id = id
            self.name = name
            self.description = description
            self.type = type
            self.ownerId = ownerId
        }
    }
}

extension Auth0.CreateRoleResponseContent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tenant": .tenant
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tenant: "tenant"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension Auth0.CreateRoleResponseContent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tenant
        case organization
        case other(String)
    }
}
