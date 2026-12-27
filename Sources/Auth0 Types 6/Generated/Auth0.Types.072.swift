public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSessionResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var userId: String?
        public var createdAt: Auth0.SessionDate?
        public var updatedAt: Auth0.SessionDate?
        public var authenticatedAt: Auth0.SessionDate?
        public var idleExpiresAt: Auth0.SessionDate?
        public var expiresAt: Auth0.SessionDate?
        public var lastInteractedAt: Auth0.SessionDate?
        public var device: Auth0.SessionDeviceMetadata?
        public var clients: [Auth0.SessionClientMetadata]?
        public var authentication: Auth0.SessionAuthenticationSignals?
        public var cookie: Auth0.SessionCookieMetadata?
        public var sessionMetadata: JSON?
        public var actor: Auth0.SessionActorMetadata?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String? = nil,
            userId: String? = nil,
            createdAt: Auth0.SessionDate? = nil,
            updatedAt: Auth0.SessionDate? = nil,
            authenticatedAt: Auth0.SessionDate? = nil,
            idleExpiresAt: Auth0.SessionDate? = nil,
            expiresAt: Auth0.SessionDate? = nil,
            lastInteractedAt: Auth0.SessionDate? = nil,
            device: Auth0.SessionDeviceMetadata? = nil,
            clients: [Auth0.SessionClientMetadata]? = nil,
            authentication: Auth0.SessionAuthenticationSignals? = nil,
            cookie: Auth0.SessionCookieMetadata? = nil,
            sessionMetadata: JSON? = nil,
            actor: Auth0.SessionActorMetadata? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.userId = userId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.authenticatedAt = authenticatedAt
            self.idleExpiresAt = idleExpiresAt
            self.expiresAt = expiresAt
            self.lastInteractedAt = lastInteractedAt
            self.device = device
            self.clients = clients
            self.authentication = authentication
            self.cookie = cookie
            self.sessionMetadata = sessionMetadata
            self.actor = actor
            self.additional = additional
        }
    }
}
