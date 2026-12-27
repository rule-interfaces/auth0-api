public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListOrganizationInvitationsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.OrganizationInvitation])
        indirect case listOrganizationInvitationsOffsetPaginatedResponseContent(Auth0.ListOrganizationInvitationsOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListOrganizationInvitationsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.OrganizationInvitation.coder).parse(json: json)) }
                if json.isObject { return .listOrganizationInvitationsOffsetPaginatedResponseContent(try Auth0.ListOrganizationInvitationsOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.OrganizationInvitation.coder).json(value)
                case .listOrganizationInvitationsOffsetPaginatedResponseContent(let value): try Auth0.ListOrganizationInvitationsOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
