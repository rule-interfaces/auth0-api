public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum GetUserGroupsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.UserGroupsResponseSchema])
        indirect case getUserGroupsPaginatedResponseContent(Auth0.GetUserGroupsPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.GetUserGroupsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["groups"]) { return .getUserGroupsPaginatedResponseContent(try Auth0.GetUserGroupsPaginatedResponseContent.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Auth0.UserGroupsResponseSchema.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.UserGroupsResponseSchema.coder).json(value)
                case .getUserGroupsPaginatedResponseContent(let value): try Auth0.GetUserGroupsPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
