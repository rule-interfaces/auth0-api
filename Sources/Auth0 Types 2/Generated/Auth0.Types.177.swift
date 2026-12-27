public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum AculClientFilter: Hashable, Sendable, JSON.Coded {
        indirect case aculClientFilterById(Auth0.AculClientFilterById)
        indirect case aculClientFilterByMetadata(Auth0.AculClientFilterByMetadata)
        case other(JSON)
    }
}

extension Auth0.AculClientFilter {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["id"]) { return .aculClientFilterById(try Auth0.AculClientFilterById.coder.parse(json: json)) }
                if json.isObject && Auth0.has(json, ["metadata"]) { return .aculClientFilterByMetadata(try Auth0.AculClientFilterByMetadata.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aculClientFilterById(let value): try Auth0.AculClientFilterById.coder.json(value)
                case .aculClientFilterByMetadata(let value): try Auth0.AculClientFilterByMetadata.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
