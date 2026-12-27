public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListFlowsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.FlowSummary])
        indirect case listFlowsOffsetPaginatedResponseContent(Auth0.ListFlowsOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListFlowsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.FlowSummary.coder).parse(json: json)) }
                if json.isObject { return .listFlowsOffsetPaginatedResponseContent(try Auth0.ListFlowsOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.FlowSummary.coder).json(value)
                case .listFlowsOffsetPaginatedResponseContent(let value): try Auth0.ListFlowsOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
