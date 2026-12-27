public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonFirebase: Hashable, Sendable, JSON.Coded {
        public var secret: String?
        public var privateKeyId: String?
        public var privateKey: String?
        public var clientEmail: String?
        public var lifetimeInSeconds: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(secret: String? = nil, privateKeyId: String? = nil, privateKey: String? = nil, clientEmail: String? = nil, lifetimeInSeconds: Int64? = nil, additional: [String: JSON] = [:]) {
            self.secret = secret
            self.privateKeyId = privateKeyId
            self.privateKey = privateKey
            self.clientEmail = clientEmail
            self.lifetimeInSeconds = lifetimeInSeconds
            self.additional = additional
        }
    }
}
