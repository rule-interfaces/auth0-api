public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListUserGrantsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.UserGrant])
        indirect case listUserGrantsOffsetPaginatedResponseContent(Auth0.ListUserGrantsOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListUserGrantsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.UserGrant.coder).parse(json: json)) }
                if json.isObject { return .listUserGrantsOffsetPaginatedResponseContent(try Auth0.ListUserGrantsOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.UserGrant.coder).json(value)
                case .listUserGrantsOffsetPaginatedResponseContent(let value): try Auth0.ListUserGrantsOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
