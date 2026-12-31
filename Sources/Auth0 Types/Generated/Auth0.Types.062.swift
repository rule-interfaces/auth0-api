public import Auth0_Types_1
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListOrganizationsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.Organization])
        indirect case listOrganizationsOffsetPaginatedResponseContent(Auth0.ListOrganizationsOffsetPaginatedResponseContent)
        indirect case listOrganizationsPaginatedResponseContent(Auth0.ListOrganizationsPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListOrganizationsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.Organization.coder).parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .listOrganizationsOffsetPaginatedResponseContent(try Auth0.ListOrganizationsOffsetPaginatedResponseContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .listOrganizationsPaginatedResponseContent(try Auth0.ListOrganizationsPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.Organization.coder).json(value)
                case .listOrganizationsOffsetPaginatedResponseContent(let value): try Auth0.ListOrganizationsOffsetPaginatedResponseContent.coder.json(value)
                case .listOrganizationsPaginatedResponseContent(let value): try Auth0.ListOrganizationsPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
