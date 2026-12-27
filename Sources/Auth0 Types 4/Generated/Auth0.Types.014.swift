public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum GetUniversalLoginTemplateResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case getUniversalLoginTemplate(Auth0.GetUniversalLoginTemplate)
        indirect case text(String)
        case other(JSON)
    }
}

extension Auth0.GetUniversalLoginTemplateResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .getUniversalLoginTemplate(try Auth0.GetUniversalLoginTemplate.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getUniversalLoginTemplate(let value): try Auth0.GetUniversalLoginTemplate.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
