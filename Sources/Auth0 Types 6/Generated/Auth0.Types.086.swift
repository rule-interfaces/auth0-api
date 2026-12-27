public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListUserRolesResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.Role])
        indirect case listUserRolesOffsetPaginatedResponseContent(Auth0.ListUserRolesOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListUserRolesResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.Role.coder).parse(json: json)) }
                if json.isObject { return .listUserRolesOffsetPaginatedResponseContent(try Auth0.ListUserRolesOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.Role.coder).json(value)
                case .listUserRolesOffsetPaginatedResponseContent(let value): try Auth0.ListUserRolesOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
