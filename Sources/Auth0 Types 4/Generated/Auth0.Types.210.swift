public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionStripeCreateCustomerParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var taxId: Auth0.FlowActionStripeTaxId?
        public var name: String?
        public var description: String?
        public var email: String?
        public var phone: String?
        public var taxExempt: String?
        public var address: Auth0.FlowActionStripeAddress?
        public var metadata: [String: String]?

        public init(
            connectionId: String,
            taxId: Auth0.FlowActionStripeTaxId? = nil,
            name: String? = nil,
            description: String? = nil,
            email: String? = nil,
            phone: String? = nil,
            taxExempt: String? = nil,
            address: Auth0.FlowActionStripeAddress? = nil,
            metadata: [String: String]? = nil
        ) {
            self.connectionId = connectionId
            self.taxId = taxId
            self.name = name
            self.description = description
            self.email = email
            self.phone = phone
            self.taxExempt = taxExempt
            self.address = address
            self.metadata = metadata
        }
    }
}
