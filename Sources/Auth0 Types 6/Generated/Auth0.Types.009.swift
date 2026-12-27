public import Auth0_Types_1
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListClientGrantOrganizationsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.Organization])
        indirect case listClientGrantOrganizationsOffsetPaginatedResponseContent(Auth0.ListClientGrantOrganizationsOffsetPaginatedResponseContent)
        indirect case listClientGrantOrganizationsPaginatedResponseContent(Auth0.ListClientGrantOrganizationsPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListClientGrantOrganizationsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.Organization.coder).parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .listClientGrantOrganizationsOffsetPaginatedResponseContent(try Auth0.ListClientGrantOrganizationsOffsetPaginatedResponseContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .listClientGrantOrganizationsPaginatedResponseContent(try Auth0.ListClientGrantOrganizationsPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.Organization.coder).json(value)
                case .listClientGrantOrganizationsOffsetPaginatedResponseContent(let value): try Auth0.ListClientGrantOrganizationsOffsetPaginatedResponseContent.coder.json(value)
                case .listClientGrantOrganizationsPaginatedResponseContent(let value): try Auth0.ListClientGrantOrganizationsPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
