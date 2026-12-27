public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceServerTokenEncryption: Hashable, Sendable, JSON.Coded {
        public let format: Auth0.ResourceServerTokenEncryption.Format
        public var encryptionKey: Auth0.ResourceServerTokenEncryptionKey

        public init(encryptionKey: Auth0.ResourceServerTokenEncryptionKey) {
            self.encryptionKey = encryptionKey
            self.format = .compactNestedJwe
        }

        private init(format: Auth0.ResourceServerTokenEncryption.Format, encryptionKey: Auth0.ResourceServerTokenEncryptionKey) {
            self.format = format
            self.encryptionKey = encryptionKey
        }
    }
}

extension Auth0.ResourceServerTokenEncryption.Format {
    public var description: String { rawValue }
}

extension Auth0.ResourceServerTokenEncryption {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compactNestedJwe = "compact-nested-jwe"
    }
}
