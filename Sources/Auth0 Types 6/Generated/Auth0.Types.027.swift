public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum UpdateDefaultDomainResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case updateDefaultCustomDomainResponseContent(Auth0.UpdateDefaultCustomDomainResponseContent)
        indirect case updateDefaultCanonicalDomainResponseContent(Auth0.UpdateDefaultCanonicalDomainResponseContent)
        case other(JSON)
    }
}

extension Auth0.UpdateDefaultDomainResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["custom_domain_id", "domain", "primary", "status", "type"]) {
                    return .updateDefaultCustomDomainResponseContent(try Auth0.UpdateDefaultCustomDomainResponseContent.coder.parse(json: json))
                }
                if json.isObject && Auth0.has(json, ["domain"]) { return .updateDefaultCanonicalDomainResponseContent(try Auth0.UpdateDefaultCanonicalDomainResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .updateDefaultCustomDomainResponseContent(let value): try Auth0.UpdateDefaultCustomDomainResponseContent.coder.json(value)
                case .updateDefaultCanonicalDomainResponseContent(let value): try Auth0.UpdateDefaultCanonicalDomainResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
