public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListGroupsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.Group])
        indirect case listGroupsPaginatedResponseContent(Auth0.ListGroupsPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListGroupsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["groups"]) { return .listGroupsPaginatedResponseContent(try Auth0.ListGroupsPaginatedResponseContent.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Auth0.Group.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.Group.coder).json(value)
                case .listGroupsPaginatedResponseContent(let value): try Auth0.ListGroupsPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
