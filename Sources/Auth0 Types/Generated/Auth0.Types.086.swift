public import Auth0_Types_1
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListUserOrganizationsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.Organization])
        indirect case listUserOrganizationsOffsetPaginatedResponseContent(Auth0.ListUserOrganizationsOffsetPaginatedResponseContent)
        indirect case listUserOrganizationsPaginatedResponseContent(Auth0.ListUserOrganizationsPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListUserOrganizationsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.Organization.coder).parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .listUserOrganizationsOffsetPaginatedResponseContent(try Auth0.ListUserOrganizationsOffsetPaginatedResponseContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .listUserOrganizationsPaginatedResponseContent(try Auth0.ListUserOrganizationsPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.Organization.coder).json(value)
                case .listUserOrganizationsOffsetPaginatedResponseContent(let value): try Auth0.ListUserOrganizationsOffsetPaginatedResponseContent.coder.json(value)
                case .listUserOrganizationsPaginatedResponseContent(let value): try Auth0.ListUserOrganizationsPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
