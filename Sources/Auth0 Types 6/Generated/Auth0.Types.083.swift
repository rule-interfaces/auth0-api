public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListUserAuthenticationMethodsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.UserAuthenticationMethod])
        indirect case listUserAuthenticationMethodsOffsetPaginatedResponseContent(Auth0.ListUserAuthenticationMethodsOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListUserAuthenticationMethodsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.UserAuthenticationMethod.coder).parse(json: json)) }
                if json.isObject { return .listUserAuthenticationMethodsOffsetPaginatedResponseContent(try Auth0.ListUserAuthenticationMethodsOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.UserAuthenticationMethod.coder).json(value)
                case .listUserAuthenticationMethodsOffsetPaginatedResponseContent(let value): try Auth0.ListUserAuthenticationMethodsOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
