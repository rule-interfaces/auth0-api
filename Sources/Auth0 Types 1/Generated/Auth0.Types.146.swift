public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlowsVaultConnectionPipedriveUninitialized: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let appId: Auth0.CreateFlowsVaultConnectionPipedriveUninitialized.AppId

        public init(name: String) {
            self.name = name
            self.appId = .pipedrive
        }

        private init(name: String, appId: Auth0.CreateFlowsVaultConnectionPipedriveUninitialized.AppId) {
            self.name = name
            self.appId = appId
        }
    }
}

extension Auth0.CreateFlowsVaultConnectionPipedriveUninitialized.AppId {
    public var description: String { rawValue }
}

extension Auth0.CreateFlowsVaultConnectionPipedriveUninitialized {
    public enum AppId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipedrive = "PIPEDRIVE"
    }
}
