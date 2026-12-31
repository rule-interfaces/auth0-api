public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFlowExecutionsPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var executions: [Auth0.FlowExecutionSummary]?

        public init(next: String? = nil, executions: [Auth0.FlowExecutionSummary]? = nil) {
            self.next = next
            self.executions = executions
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFlowsOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Double?
        public var limit: Double?
        public var total: Double?
        public var flows: [Auth0.FlowSummary]?

        public init(start: Double? = nil, limit: Double? = nil, total: Double? = nil, flows: [Auth0.FlowSummary]? = nil) {
            self.start = start
            self.limit = limit
            self.total = total
            self.flows = flows
        }
    }
}
