public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionPipedriveAddPersonParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var name: String
        public var email: String?
        public var phone: String?
        public var ownerId: Auth0.FlowActionPipedriveAddPersonParamsOwnerId?
        public var organizationId: Auth0.FlowActionPipedriveAddPersonParamsOrganizationId?
        public var fields: JSON?

        public init(
            connectionId: String,
            name: String,
            email: String? = nil,
            phone: String? = nil,
            ownerId: Auth0.FlowActionPipedriveAddPersonParamsOwnerId? = nil,
            organizationId: Auth0.FlowActionPipedriveAddPersonParamsOrganizationId? = nil,
            fields: JSON? = nil
        ) {
            self.connectionId = connectionId
            self.name = name
            self.email = email
            self.phone = phone
            self.ownerId = ownerId
            self.organizationId = organizationId
            self.fields = fields
        }
    }
}
