public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListOrganizationAllConnectionsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.OrganizationAllConnectionPost])
        indirect case listOrganizationAllConnectionsOffsetPaginatedResponseContent(Auth0.ListOrganizationAllConnectionsOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListOrganizationAllConnectionsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.OrganizationAllConnectionPost.coder).parse(json: json)) }
                if json.isObject {
                    return .listOrganizationAllConnectionsOffsetPaginatedResponseContent(try Auth0.ListOrganizationAllConnectionsOffsetPaginatedResponseContent.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.OrganizationAllConnectionPost.coder).json(value)
                case .listOrganizationAllConnectionsOffsetPaginatedResponseContent(let value): try Auth0.ListOrganizationAllConnectionsOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
