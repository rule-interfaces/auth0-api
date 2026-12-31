public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionHubspotEnrollContactParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var email: String
        public var workflowId: Auth0.FlowActionHubspotEnrollContactParamsWorkflowId

        public init(connectionId: String, email: String, workflowId: Auth0.FlowActionHubspotEnrollContactParamsWorkflowId) {
            self.connectionId = connectionId
            self.email = email
            self.workflowId = workflowId
        }
    }
}
