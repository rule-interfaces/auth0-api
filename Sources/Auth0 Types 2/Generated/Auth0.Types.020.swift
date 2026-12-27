public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimTokenItem: Hashable, Sendable, JSON.Coded {
        public var tokenId: String?
        public var scopes: [String]?
        public var createdAt: String?
        public var validUntil: String?
        public var lastUsedAt: String?
        @Rest
        public var additional: [String: JSON]

        public init(tokenId: String? = nil, scopes: [String]? = nil, createdAt: String? = nil, validUntil: String? = nil, lastUsedAt: String? = nil, additional: [String: JSON] = [:]) {
            self.tokenId = tokenId
            self.scopes = scopes
            self.createdAt = createdAt
            self.validUntil = validUntil
            self.lastUsedAt = lastUsedAt
            self.additional = additional
        }
    }
}
