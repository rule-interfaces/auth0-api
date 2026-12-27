public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEncryptionKeyPublicWrappingResponseContent: Hashable, Sendable, JSON.Coded {
        public var publicKey: String
        public let algorithm: Auth0.CreateEncryptionKeyPublicWrappingResponseContent.Algorithm
        @Rest
        public var additional: [String: JSON]

        public init(publicKey: String, additional: [String: JSON] = [:]) {
            self.publicKey = publicKey
            self.additional = additional
            self.algorithm = .ckmRsaAesKeyWrap
        }

        private init(publicKey: String, algorithm: Auth0.CreateEncryptionKeyPublicWrappingResponseContent.Algorithm, additional: [String: JSON]) {
            self.publicKey = publicKey
            self.algorithm = algorithm
            self.additional = additional
        }
    }
}

extension Auth0.CreateEncryptionKeyPublicWrappingResponseContent.Algorithm {
    public var description: String { rawValue }
}

extension Auth0.CreateEncryptionKeyPublicWrappingResponseContent {
    public enum Algorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ckmRsaAesKeyWrap = "CKM_RSA_AES_KEY_WRAP"
    }
}
