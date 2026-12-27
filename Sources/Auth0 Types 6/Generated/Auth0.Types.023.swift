public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum ListConnectionsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.ConnectionForList])
        indirect case listConnectionsOffsetPaginatedResponseContent(Auth0.ListConnectionsOffsetPaginatedResponseContent)
        indirect case listConnectionsCheckpointPaginatedResponseContent(Auth0.ListConnectionsCheckpointPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListConnectionsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.ConnectionForList.coder).parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .listConnectionsOffsetPaginatedResponseContent(try Auth0.ListConnectionsOffsetPaginatedResponseContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .listConnectionsCheckpointPaginatedResponseContent(try Auth0.ListConnectionsCheckpointPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.ConnectionForList.coder).json(value)
                case .listConnectionsOffsetPaginatedResponseContent(let value): try Auth0.ListConnectionsOffsetPaginatedResponseContent.coder.json(value)
                case .listConnectionsCheckpointPaginatedResponseContent(let value): try Auth0.ListConnectionsCheckpointPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
