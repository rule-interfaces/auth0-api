public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientMobileiOS: Hashable, Sendable, JSON.Coded {
        public var teamId: String?
        public var appBundleIdentifier: String?
        @Rest
        public var additional: [String: JSON]

        public init(teamId: String? = nil, appBundleIdentifier: String? = nil, additional: [String: JSON] = [:]) {
            self.teamId = teamId
            self.appBundleIdentifier = appBundleIdentifier
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientRefreshTokenPolicy: Hashable, Sendable, JSON.Coded {
        public var audience: String
        public var scope: [String]

        public init(audience: String, scope: [String]) {
            self.audience = audience
            self.scope = scope
        }
    }
}
