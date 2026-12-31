public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionStripeFindCustomersParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var email: String

        public init(connectionId: String, email: String) {
            self.connectionId = connectionId
            self.email = email
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionStripeGetCustomerParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var id: String

        public init(connectionId: String, id: String) {
            self.connectionId = connectionId
            self.id = id
        }
    }
}
