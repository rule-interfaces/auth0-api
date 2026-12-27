public import Auth0_Types_1
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListUsersResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.UserResponseSchema])
        indirect case listUsersOffsetPaginatedResponseContent(Auth0.ListUsersOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListUsersResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.UserResponseSchema.coder).parse(json: json)) }
                if json.isObject { return .listUsersOffsetPaginatedResponseContent(try Auth0.ListUsersOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.UserResponseSchema.coder).json(value)
                case .listUsersOffsetPaginatedResponseContent(let value): try Auth0.ListUsersOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
