public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListHooksResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.Hook])
        indirect case listHooksOffsetPaginatedResponseContent(Auth0.ListHooksOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListHooksResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.Hook.coder).parse(json: json)) }
                if json.isObject { return .listHooksOffsetPaginatedResponseContent(try Auth0.ListHooksOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.Hook.coder).json(value)
                case .listHooksOffsetPaginatedResponseContent(let value): try Auth0.ListHooksOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
