public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateKeysNetworkAclsResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let alg: Auth0.CreateKeysNetworkAclsResponseContent.Alg
        public var fingerprint: String
        public var createdAt: String
        public var updatedAt: String

        public init(id: String, name: String, fingerprint: String, createdAt: String, updatedAt: String) {
            self.id = id
            self.name = name
            self.fingerprint = fingerprint
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.alg = .hmacSha256
        }

        private init(id: String, name: String, alg: Auth0.CreateKeysNetworkAclsResponseContent.Alg, fingerprint: String, createdAt: String, updatedAt: String) {
            self.id = id
            self.name = name
            self.alg = alg
            self.fingerprint = fingerprint
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Auth0.CreateKeysNetworkAclsResponseContent.Alg {
    public var description: String { rawValue }
}

extension Auth0.CreateKeysNetworkAclsResponseContent {
    public enum Alg: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hmacSha256 = "hmac-sha256"
    }
}
