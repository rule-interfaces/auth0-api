public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScimTokenResponseContent: Hashable, Sendable, JSON.Coded {
        public var tokenId: String?
        public var token: String?
        public var scopes: [String]?
        public var createdAt: String?
        public var validUntil: String?

        public init(tokenId: String? = nil, token: String? = nil, scopes: [String]? = nil, createdAt: String? = nil, validUntil: String? = nil) {
            self.tokenId = tokenId
            self.token = token
            self.scopes = scopes
            self.createdAt = createdAt
            self.validUntil = validUntil
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionAuthenticationPurpose: Hashable, Sendable, JSON.Coded {
        public var active: Bool

        public init(active: Bool) {
            self.active = active
        }
    }
}
