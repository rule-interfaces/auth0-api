public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionJwtVerifyJwtParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var token: String
        public var audience: String?
        public var issuer: String?

        public init(connectionId: String, token: String, audience: String? = nil, issuer: String? = nil) {
            self.connectionId = connectionId
            self.token = token
            self.audience = audience
            self.issuer = issuer
        }
    }
}
