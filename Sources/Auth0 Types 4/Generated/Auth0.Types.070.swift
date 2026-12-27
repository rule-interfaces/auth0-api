public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRefreshTokenResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var userId: String?
        public var createdAt: Auth0.RefreshTokenDate?
        public var idleExpiresAt: Auth0.RefreshTokenDate?
        public var expiresAt: Auth0.RefreshTokenDate?
        public var device: Auth0.RefreshTokenDevice?
        public var clientId: String?
        public var sessionId: String?
        public var rotating: Bool?
        public var resourceServers: [Auth0.RefreshTokenResourceServer]?
        public var refreshTokenMetadata: JSON?
        public var lastExchangedAt: Auth0.RefreshTokenDate?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String? = nil,
            userId: String? = nil,
            createdAt: Auth0.RefreshTokenDate? = nil,
            idleExpiresAt: Auth0.RefreshTokenDate? = nil,
            expiresAt: Auth0.RefreshTokenDate? = nil,
            device: Auth0.RefreshTokenDevice? = nil,
            clientId: String? = nil,
            sessionId: String? = nil,
            rotating: Bool? = nil,
            resourceServers: [Auth0.RefreshTokenResourceServer]? = nil,
            refreshTokenMetadata: JSON? = nil,
            lastExchangedAt: Auth0.RefreshTokenDate? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.userId = userId
            self.createdAt = createdAt
            self.idleExpiresAt = idleExpiresAt
            self.expiresAt = expiresAt
            self.device = device
            self.clientId = clientId
            self.sessionId = sessionId
            self.rotating = rotating
            self.resourceServers = resourceServers
            self.refreshTokenMetadata = refreshTokenMetadata
            self.lastExchangedAt = lastExchangedAt
            self.additional = additional
        }
    }
}
