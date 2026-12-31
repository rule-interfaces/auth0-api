public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum SessionActorClaimValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Auth0.SessionActorClaimValue {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
