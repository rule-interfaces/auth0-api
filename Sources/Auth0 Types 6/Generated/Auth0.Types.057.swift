public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListOrganizationConnectionsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.OrganizationConnection])
        indirect case listOrganizationConnectionsOffsetPaginatedResponseContent(Auth0.ListOrganizationConnectionsOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListOrganizationConnectionsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.OrganizationConnection.coder).parse(json: json)) }
                if json.isObject { return .listOrganizationConnectionsOffsetPaginatedResponseContent(try Auth0.ListOrganizationConnectionsOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.OrganizationConnection.coder).json(value)
                case .listOrganizationConnectionsOffsetPaginatedResponseContent(let value): try Auth0.ListOrganizationConnectionsOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
