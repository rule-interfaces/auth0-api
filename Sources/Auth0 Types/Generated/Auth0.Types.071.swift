public import Auth0_Types_1
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListSelfServiceProfilesResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.SelfServiceProfile])
        indirect case listSelfServiceProfilesPaginatedResponseContent(Auth0.ListSelfServiceProfilesPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListSelfServiceProfilesResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.SelfServiceProfile.coder).parse(json: json)) }
                if json.isObject { return .listSelfServiceProfilesPaginatedResponseContent(try Auth0.ListSelfServiceProfilesPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.SelfServiceProfile.coder).json(value)
                case .listSelfServiceProfilesPaginatedResponseContent(let value): try Auth0.ListSelfServiceProfilesPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
