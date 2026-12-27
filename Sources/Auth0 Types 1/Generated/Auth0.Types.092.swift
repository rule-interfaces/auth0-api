import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonLayer: Hashable, Sendable, JSON.Coded {
        @Named("providerId")
        public var providerId: String
        @Named("keyId")
        public var keyId: String
        @Named("privateKey")
        public var privateKey: String
        public var principal: String?
        public var expiration: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(providerId: String, keyId: String, privateKey: String, principal: String? = nil, expiration: Int64? = nil, additional: [String: JSON] = [:]) {
            self.providerId = providerId
            self.keyId = keyId
            self.privateKey = privateKey
            self.principal = principal
            self.expiration = expiration
            self.additional = additional
        }
    }
}
