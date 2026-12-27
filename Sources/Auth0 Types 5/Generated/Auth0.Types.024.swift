public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListClientGrantResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.ClientGrantResponseContent])
        indirect case listClientGrantOffsetPaginatedResponseContent(Auth0.ListClientGrantOffsetPaginatedResponseContent)
        indirect case listClientGrantPaginatedResponseContent(Auth0.ListClientGrantPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListClientGrantResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.ClientGrantResponseContent.coder).parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .listClientGrantOffsetPaginatedResponseContent(try Auth0.ListClientGrantOffsetPaginatedResponseContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .listClientGrantPaginatedResponseContent(try Auth0.ListClientGrantPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.ClientGrantResponseContent.coder).json(value)
                case .listClientGrantOffsetPaginatedResponseContent(let value): try Auth0.ListClientGrantOffsetPaginatedResponseContent.coder.json(value)
                case .listClientGrantPaginatedResponseContent(let value): try Auth0.ListClientGrantPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
