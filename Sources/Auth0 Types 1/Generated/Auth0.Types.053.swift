public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangePasswordTicketIdentity: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public let provider: Auth0.ChangePasswordTicketIdentity.Provider
        public var connectionId: String?

        public init(userId: String, connectionId: String? = nil) {
            self.userId = userId
            self.connectionId = connectionId
            self.provider = .auth0
        }

        private init(userId: String, provider: Auth0.ChangePasswordTicketIdentity.Provider, connectionId: String?) {
            self.userId = userId
            self.provider = provider
            self.connectionId = connectionId
        }
    }
}

extension Auth0.ChangePasswordTicketIdentity.Provider {
    public var description: String { rawValue }
}

extension Auth0.ChangePasswordTicketIdentity {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auth0
    }
}
