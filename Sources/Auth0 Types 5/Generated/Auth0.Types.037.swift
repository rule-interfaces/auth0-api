public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum GetFlowsExecutionsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.FlowExecutionSummary])
        indirect case listFlowExecutionsOffsetPaginatedResponseContent(Auth0.ListFlowExecutionsOffsetPaginatedResponseContent)
        indirect case listFlowExecutionsPaginatedResponseContent(Auth0.ListFlowExecutionsPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.GetFlowsExecutionsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.FlowExecutionSummary.coder).parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .listFlowExecutionsOffsetPaginatedResponseContent(try Auth0.ListFlowExecutionsOffsetPaginatedResponseContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .listFlowExecutionsPaginatedResponseContent(try Auth0.ListFlowExecutionsPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.FlowExecutionSummary.coder).json(value)
                case .listFlowExecutionsOffsetPaginatedResponseContent(let value): try Auth0.ListFlowExecutionsOffsetPaginatedResponseContent.coder.json(value)
                case .listFlowExecutionsPaginatedResponseContent(let value): try Auth0.ListFlowExecutionsPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
