public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum FormNodePointer: Hashable, Sendable, JSON.Coded {
        indirect case formsCustomIdentifier(String)
        indirect case ending(String)
        case other(JSON)
    }
}

extension Auth0.FormNodePointer {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("$ending")].contains(json) { return .ending(try String.coder.parse(json: json)) }
                if json.isString { return .formsCustomIdentifier(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .formsCustomIdentifier(let value): try String.coder.json(value)
                case .ending(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
