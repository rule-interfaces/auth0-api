public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionStripeDeleteTaxIdParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var customerId: String
        public var id: String

        public init(connectionId: String, customerId: String, id: String) {
            self.connectionId = connectionId
            self.customerId = customerId
            self.id = id
        }
    }
}
