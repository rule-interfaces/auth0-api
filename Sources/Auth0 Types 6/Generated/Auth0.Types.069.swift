public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListRolesResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.Role])
        indirect case listRolesOffsetPaginatedResponseContent(Auth0.ListRolesOffsetPaginatedResponseContent)
        indirect case listRolesCheckpointPaginatedResponseContent(Auth0.ListRolesCheckpointPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListRolesResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["start", "limit", "total"]) {
                    return .listRolesOffsetPaginatedResponseContent(try Auth0.ListRolesOffsetPaginatedResponseContent.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Auth0.Role.coder).parse(json: json)) }
                if json.isObject { return .listRolesCheckpointPaginatedResponseContent(try Auth0.ListRolesCheckpointPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.Role.coder).json(value)
                case .listRolesOffsetPaginatedResponseContent(let value): try Auth0.ListRolesOffsetPaginatedResponseContent.coder.json(value)
                case .listRolesCheckpointPaginatedResponseContent(let value): try Auth0.ListRolesCheckpointPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
