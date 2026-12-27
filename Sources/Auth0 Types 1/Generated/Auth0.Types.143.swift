public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlowsVaultConnectionJwtUninitialized: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let appId: Auth0.CreateFlowsVaultConnectionJwtUninitialized.AppId

        public init(name: String) {
            self.name = name
            self.appId = .jwt
        }

        private init(name: String, appId: Auth0.CreateFlowsVaultConnectionJwtUninitialized.AppId) {
            self.name = name
            self.appId = appId
        }
    }
}

extension Auth0.CreateFlowsVaultConnectionJwtUninitialized.AppId {
    public var description: String { rawValue }
}

extension Auth0.CreateFlowsVaultConnectionJwtUninitialized {
    public enum AppId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwt = "JWT"
    }
}
