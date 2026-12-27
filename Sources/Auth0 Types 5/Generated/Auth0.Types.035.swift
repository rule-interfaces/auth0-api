public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListFlowsVaultConnectionsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.FlowsVaultConnectionSummary])
        indirect case listFlowsVaultConnectionsOffsetPaginatedResponseContent(Auth0.ListFlowsVaultConnectionsOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListFlowsVaultConnectionsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.FlowsVaultConnectionSummary.coder).parse(json: json)) }
                if json.isObject { return .listFlowsVaultConnectionsOffsetPaginatedResponseContent(try Auth0.ListFlowsVaultConnectionsOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.FlowsVaultConnectionSummary.coder).json(value)
                case .listFlowsVaultConnectionsOffsetPaginatedResponseContent(let value): try Auth0.ListFlowsVaultConnectionsOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
