public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionStripeCreatePortalSessionParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var customerId: String
        public var returnUrl: String?

        public init(connectionId: String, customerId: String, returnUrl: String? = nil) {
            self.connectionId = connectionId
            self.customerId = customerId
            self.returnUrl = returnUrl
        }
    }
}
