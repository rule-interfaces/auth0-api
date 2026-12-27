public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAgentsResponseContent: Hashable, Sendable, JSON.Coded {
        public var agents: [Auth0.AgentResponseContent]
        public var next: String?

        public init(agents: [Auth0.AgentResponseContent], next: String? = nil) {
            self.agents = agents
            self.next = next
        }
    }
}
