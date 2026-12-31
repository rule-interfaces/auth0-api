public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationEnabledConnection: Hashable, Sendable, JSON.Coded {
        public var connectionId: String?
        public var assignMembershipOnLogin: Bool?
        public var showAsButton: Bool?
        public var isSignupEnabled: Bool?
        public var connection: Auth0.OrganizationConnectionInformation?
        @Rest
        public var additional: [String: JSON]

        public init(
            connectionId: String? = nil,
            assignMembershipOnLogin: Bool? = nil,
            showAsButton: Bool? = nil,
            isSignupEnabled: Bool? = nil,
            connection: Auth0.OrganizationConnectionInformation? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.connectionId = connectionId
            self.assignMembershipOnLogin = assignMembershipOnLogin
            self.showAsButton = showAsButton
            self.isSignupEnabled = isSignupEnabled
            self.connection = connection
            self.additional = additional
        }
    }
}
