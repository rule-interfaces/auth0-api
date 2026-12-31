public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListOrganizationMembersResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.OrganizationMember])
        indirect case listOrganizationMembersOffsetPaginatedResponseContent(Auth0.ListOrganizationMembersOffsetPaginatedResponseContent)
        indirect case listOrganizationMembersPaginatedResponseContent(Auth0.ListOrganizationMembersPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListOrganizationMembersResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.OrganizationMember.coder).parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .listOrganizationMembersOffsetPaginatedResponseContent(try Auth0.ListOrganizationMembersOffsetPaginatedResponseContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .listOrganizationMembersPaginatedResponseContent(try Auth0.ListOrganizationMembersPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.OrganizationMember.coder).json(value)
                case .listOrganizationMembersOffsetPaginatedResponseContent(let value): try Auth0.ListOrganizationMembersOffsetPaginatedResponseContent.coder.json(value)
                case .listOrganizationMembersPaginatedResponseContent(let value): try Auth0.ListOrganizationMembersPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
