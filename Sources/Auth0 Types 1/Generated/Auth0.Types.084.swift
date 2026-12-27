public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonSlack: Hashable, Sendable, JSON.Coded {
        public var team: String
        @Rest
        public var additional: [String: JSON]

        public init(team: String, additional: [String: JSON] = [:]) {
            self.team = team
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonSentry: Hashable, Sendable, JSON.Coded {
        public var orgSlug: String?
        public var baseUrl: String?
        @Rest
        public var additional: [String: JSON]

        public init(orgSlug: String? = nil, baseUrl: String? = nil, additional: [String: JSON] = [:]) {
            self.orgSlug = orgSlug
            self.baseUrl = baseUrl
            self.additional = additional
        }
    }
}
