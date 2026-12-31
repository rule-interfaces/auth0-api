public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum ListNetworkAclsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case listNetworkAclsOffsetPaginatedResponseContent(Auth0.ListNetworkAclsOffsetPaginatedResponseContent)
        indirect case list([Auth0.NetworkAclsResponseContent])
        case other(JSON)
    }
}

extension Auth0.ListNetworkAclsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .listNetworkAclsOffsetPaginatedResponseContent(try Auth0.ListNetworkAclsOffsetPaginatedResponseContent.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Auth0.NetworkAclsResponseContent.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .listNetworkAclsOffsetPaginatedResponseContent(let value): try Auth0.ListNetworkAclsOffsetPaginatedResponseContent.coder.json(value)
                case .list(let value): try JSON.Array(Auth0.NetworkAclsResponseContent.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
