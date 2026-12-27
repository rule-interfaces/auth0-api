public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListUserPermissionsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.UserPermissionSchema])
        indirect case listUserPermissionsOffsetPaginatedResponseContent(Auth0.ListUserPermissionsOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListUserPermissionsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.UserPermissionSchema.coder).parse(json: json)) }
                if json.isObject { return .listUserPermissionsOffsetPaginatedResponseContent(try Auth0.ListUserPermissionsOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.UserPermissionSchema.coder).json(value)
                case .listUserPermissionsOffsetPaginatedResponseContent(let value): try Auth0.ListUserPermissionsOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
