public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionForOrganization: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var assignMembershipOnLogin: Bool?
        public var showAsButton: Bool?
        public var isSignupEnabled: Bool?

        public init(connectionId: String, assignMembershipOnLogin: Bool? = nil, showAsButton: Bool? = nil, isSignupEnabled: Bool? = nil) {
            self.connectionId = connectionId
            self.assignMembershipOnLogin = assignMembershipOnLogin
            self.showAsButton = showAsButton
            self.isSignupEnabled = isSignupEnabled
        }
    }
}
