public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupStripeKeyPair: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectioSetupStripeKeyPair.TypeValue
        public var privateKey: String
        public var publicKey: String

        public init(privateKey: String, publicKey: String) {
            self.privateKey = privateKey
            self.publicKey = publicKey
            self.type = .keyPair
        }

        private init(type: Auth0.FlowsVaultConnectioSetupStripeKeyPair.TypeValue, privateKey: String, publicKey: String) {
            self.type = type
            self.privateKey = privateKey
            self.publicKey = publicKey
        }
    }
}

extension Auth0.FlowsVaultConnectioSetupStripeKeyPair.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectioSetupStripeKeyPair {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keyPair = "KEY_PAIR"
    }
}
