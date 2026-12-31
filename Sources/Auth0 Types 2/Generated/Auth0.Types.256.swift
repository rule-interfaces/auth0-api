public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionSalesforceGetLeadParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var leadId: String

        public init(connectionId: String, leadId: String) {
            self.connectionId = connectionId
            self.leadId = leadId
        }
    }
}
