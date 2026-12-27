public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListOrganizationClientGrantsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.OrganizationClientGrant])
        indirect case listOrganizationClientGrantsOffsetPaginatedResponseContent(Auth0.ListOrganizationClientGrantsOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListOrganizationClientGrantsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.OrganizationClientGrant.coder).parse(json: json)) }
                if json.isObject { return .listOrganizationClientGrantsOffsetPaginatedResponseContent(try Auth0.ListOrganizationClientGrantsOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.OrganizationClientGrant.coder).json(value)
                case .listOrganizationClientGrantsOffsetPaginatedResponseContent(let value): try Auth0.ListOrganizationClientGrantsOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
