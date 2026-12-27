public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonAWS: Hashable, Sendable, JSON.Coded {
        public var principal: String?
        public var role: String?
        public var lifetimeInSeconds: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(principal: String? = nil, role: String? = nil, lifetimeInSeconds: Int64? = nil, additional: [String: JSON] = [:]) {
            self.principal = principal
            self.role = role
            self.lifetimeInSeconds = lifetimeInSeconds
            self.additional = additional
        }
    }
}
