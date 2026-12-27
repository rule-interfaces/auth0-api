public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum ListResourceServerResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.ResourceServer])
        indirect case listResourceServerOffsetPaginatedResponseContent(Auth0.ListResourceServerOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListResourceServerResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.ResourceServer.coder).parse(json: json)) }
                if json.isObject { return .listResourceServerOffsetPaginatedResponseContent(try Auth0.ListResourceServerOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.ResourceServer.coder).json(value)
                case .listResourceServerOffsetPaginatedResponseContent(let value): try Auth0.ListResourceServerOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
