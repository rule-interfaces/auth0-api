public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum GetDefaultDomainResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case getDefaultCustomDomainResponseContent(Auth0.GetDefaultCustomDomainResponseContent)
        indirect case getDefaultCanonicalDomainResponseContent(Auth0.GetDefaultCanonicalDomainResponseContent)
        case other(JSON)
    }
}

extension Auth0.GetDefaultDomainResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["custom_domain_id", "domain", "primary", "status", "type"]) {
                    return .getDefaultCustomDomainResponseContent(try Auth0.GetDefaultCustomDomainResponseContent.coder.parse(json: json))
                }
                if json.isObject && Auth0.has(json, ["domain"]) { return .getDefaultCanonicalDomainResponseContent(try Auth0.GetDefaultCanonicalDomainResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getDefaultCustomDomainResponseContent(let value): try Auth0.GetDefaultCustomDomainResponseContent.coder.json(value)
                case .getDefaultCanonicalDomainResponseContent(let value): try Auth0.GetDefaultCanonicalDomainResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
