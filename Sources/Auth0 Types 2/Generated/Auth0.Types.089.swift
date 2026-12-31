public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServiceProfileUserAttribute: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String
        public var isOptional: Bool

        public init(name: String, description: String, isOptional: Bool) {
            self.name = name
            self.description = description
            self.isOptional = isOptional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServiceProfileSsoTicketEnabledOrganization: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var assignMembershipOnLogin: Bool?
        public var showAsButton: Bool?

        public init(organizationId: String, assignMembershipOnLogin: Bool? = nil, showAsButton: Bool? = nil) {
            self.organizationId = organizationId
            self.assignMembershipOnLogin = assignMembershipOnLogin
            self.showAsButton = showAsButton
        }
    }
}
