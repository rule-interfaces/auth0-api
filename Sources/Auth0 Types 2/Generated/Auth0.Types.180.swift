public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum AculDomainFilter: Hashable, Sendable, JSON.Coded {
        indirect case aculDomainFilterById(Auth0.AculDomainFilterById)
        indirect case aculDomainFilterByMetadata(Auth0.AculDomainFilterByMetadata)
        case other(JSON)
    }
}

extension Auth0.AculDomainFilter {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["id"]) { return .aculDomainFilterById(try Auth0.AculDomainFilterById.coder.parse(json: json)) }
                if json.isObject && Auth0.has(json, ["metadata"]) { return .aculDomainFilterByMetadata(try Auth0.AculDomainFilterByMetadata.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aculDomainFilterById(let value): try Auth0.AculDomainFilterById.coder.json(value)
                case .aculDomainFilterByMetadata(let value): try Auth0.AculDomainFilterByMetadata.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
