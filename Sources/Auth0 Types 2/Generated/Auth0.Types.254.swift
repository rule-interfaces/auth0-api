public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionSalesforceCreateLeadParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var lastName: String
        public var company: String
        public var firstName: String?
        public var email: String?
        public var phone: String?
        public var payload: JSON?

        public init(connectionId: String, lastName: String, company: String, firstName: String? = nil, email: String? = nil, phone: String? = nil, payload: JSON? = nil) {
            self.connectionId = connectionId
            self.lastName = lastName
            self.company = company
            self.firstName = firstName
            self.email = email
            self.phone = phone
            self.payload = payload
        }
    }
}
