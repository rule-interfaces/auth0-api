public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum RoleOwnerId: Hashable, Sendable, JSON.Coded {
        indirect case organizationId(String)
        indirect case auth0(String)
        case other(JSON)
    }
}

extension Auth0.RoleOwnerId {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auth0")].contains(json) { return .auth0(try String.coder.parse(json: json)) }
                if json.isString { return .organizationId(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organizationId(let value): try String.coder.json(value)
                case .auth0(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
