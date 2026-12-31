public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListLogResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.Log])
        indirect case listLogOffsetPaginatedResponseContent(Auth0.ListLogOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListLogResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.Log.coder).parse(json: json)) }
                if json.isObject { return .listLogOffsetPaginatedResponseContent(try Auth0.ListLogOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.Log.coder).json(value)
                case .listLogOffsetPaginatedResponseContent(let value): try Auth0.ListLogOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
