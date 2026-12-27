public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListEncryptionKeysResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.EncryptionKey])
        indirect case listEncryptionKeyOffsetPaginatedResponseContent(Auth0.ListEncryptionKeyOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListEncryptionKeysResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.EncryptionKey.coder).parse(json: json)) }
                if json.isObject { return .listEncryptionKeyOffsetPaginatedResponseContent(try Auth0.ListEncryptionKeyOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.EncryptionKey.coder).json(value)
                case .listEncryptionKeyOffsetPaginatedResponseContent(let value): try Auth0.ListEncryptionKeyOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
