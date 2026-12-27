public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    public enum UpdateUniversalLoginTemplateRequestContent: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(Auth0.UpdateUniversalLoginTemplateRequestContent.Object)
        case other(JSON)
    }
}

extension Auth0.UpdateUniversalLoginTemplateRequestContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["template"]) { return .object(try Auth0.UpdateUniversalLoginTemplateRequestContent.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try Auth0.UpdateUniversalLoginTemplateRequestContent.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Auth0.UpdateUniversalLoginTemplateRequestContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var template: String

        public init(template: String) {
            self.template = template
        }
    }
}
