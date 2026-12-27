public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlowsVaultConnectionHttpUninitialized: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let appId: Auth0.CreateFlowsVaultConnectionHttpUninitialized.AppId

        public init(name: String) {
            self.name = name
            self.appId = .http
        }

        private init(name: String, appId: Auth0.CreateFlowsVaultConnectionHttpUninitialized.AppId) {
            self.name = name
            self.appId = appId
        }
    }
}

extension Auth0.CreateFlowsVaultConnectionHttpUninitialized.AppId {
    public var description: String { rawValue }
}

extension Auth0.CreateFlowsVaultConnectionHttpUninitialized {
    public enum AppId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http = "HTTP"
    }
}
