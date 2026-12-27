public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlowsVaultConnectionClearbitUninitialized: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let appId: Auth0.CreateFlowsVaultConnectionClearbitUninitialized.AppId

        public init(name: String) {
            self.name = name
            self.appId = .clearbit
        }

        private init(name: String, appId: Auth0.CreateFlowsVaultConnectionClearbitUninitialized.AppId) {
            self.name = name
            self.appId = appId
        }
    }
}

extension Auth0.CreateFlowsVaultConnectionClearbitUninitialized.AppId {
    public var description: String { rawValue }
}

extension Auth0.CreateFlowsVaultConnectionClearbitUninitialized {
    public enum AppId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clearbit = "CLEARBIT"
    }
}
