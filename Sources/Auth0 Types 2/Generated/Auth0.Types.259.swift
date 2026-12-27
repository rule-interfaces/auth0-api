public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionStripeAddTaxIdParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var customerId: String
        public var type: String
        public var value: String

        public init(connectionId: String, customerId: String, type: String, value: String) {
            self.connectionId = connectionId
            self.customerId = customerId
            self.type = type
            self.value = value
        }
    }
}
