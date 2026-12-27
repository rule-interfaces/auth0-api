public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlowsVaultConnectionAuth0OauthApp: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let appId: Auth0.CreateFlowsVaultConnectionAuth0OauthApp.AppId
        public var setup: Auth0.FlowsVaultConnectioSetupOauthApp

        public init(name: String, setup: Auth0.FlowsVaultConnectioSetupOauthApp) {
            self.name = name
            self.setup = setup
            self.appId = .auth0
        }

        private init(name: String, appId: Auth0.CreateFlowsVaultConnectionAuth0OauthApp.AppId, setup: Auth0.FlowsVaultConnectioSetupOauthApp) {
            self.name = name
            self.appId = appId
            self.setup = setup
        }
    }
}

extension Auth0.CreateFlowsVaultConnectionAuth0OauthApp.AppId {
    public var description: String { rawValue }
}

extension Auth0.CreateFlowsVaultConnectionAuth0OauthApp {
    public enum AppId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auth0 = "AUTH0"
    }
}
