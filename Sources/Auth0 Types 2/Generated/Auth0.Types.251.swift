public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionJwtSignJwtParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var payload: JSON?
        public var subject: String?
        public var issuer: String?
        public var audience: String?
        public var expiresIn: String?

        public init(connectionId: String, payload: JSON? = nil, subject: String? = nil, issuer: String? = nil, audience: String? = nil, expiresIn: String? = nil) {
            self.connectionId = connectionId
            self.payload = payload
            self.subject = subject
            self.issuer = issuer
            self.audience = audience
            self.expiresIn = expiresIn
        }
    }
}
