public import Auth0_Types_1
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListCustomDomainsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.CustomDomain])
        indirect case listCustomDomainsPaginatedResponseContent(Auth0.ListCustomDomainsPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListCustomDomainsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["custom_domains"]) {
                    return .listCustomDomainsPaginatedResponseContent(try Auth0.ListCustomDomainsPaginatedResponseContent.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Auth0.CustomDomain.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.CustomDomain.coder).json(value)
                case .listCustomDomainsPaginatedResponseContent(let value): try Auth0.ListCustomDomainsPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
