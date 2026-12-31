public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionActivecampaignUpsertContactParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var email: String
        public var firstName: String?
        public var lastName: String?
        public var phone: String?
        public var customFields: JSON?

        public init(connectionId: String, email: String, firstName: String? = nil, lastName: String? = nil, phone: String? = nil, customFields: JSON? = nil) {
            self.connectionId = connectionId
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.customFields = customFields
        }
    }
}
