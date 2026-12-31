public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionSalesforceUpdateLeadParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var leadId: String
        public var payload: JSON?

        public init(connectionId: String, leadId: String, payload: JSON? = nil) {
            self.connectionId = connectionId
            self.leadId = leadId
            self.payload = payload
        }
    }
}
