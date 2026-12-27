public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListRolePermissionsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.PermissionsResponsePayload])
        indirect case listRolePermissionsOffsetPaginatedResponseContent(Auth0.ListRolePermissionsOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListRolePermissionsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.PermissionsResponsePayload.coder).parse(json: json)) }
                if json.isObject { return .listRolePermissionsOffsetPaginatedResponseContent(try Auth0.ListRolePermissionsOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.PermissionsResponsePayload.coder).json(value)
                case .listRolePermissionsOffsetPaginatedResponseContent(let value): try Auth0.ListRolePermissionsOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
