public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlowsVaultConnectionActivecampaignApiKey: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let appId: Auth0.CreateFlowsVaultConnectionActivecampaignApiKey.AppId
        public var setup: Auth0.FlowsVaultConnectioSetupApiKeyWithBaseUrl

        public init(name: String, setup: Auth0.FlowsVaultConnectioSetupApiKeyWithBaseUrl) {
            self.name = name
            self.setup = setup
            self.appId = .activecampaign
        }

        private init(name: String, appId: Auth0.CreateFlowsVaultConnectionActivecampaignApiKey.AppId, setup: Auth0.FlowsVaultConnectioSetupApiKeyWithBaseUrl) {
            self.name = name
            self.appId = appId
            self.setup = setup
        }
    }
}

extension Auth0.CreateFlowsVaultConnectionActivecampaignApiKey.AppId {
    public var description: String { rawValue }
}

extension Auth0.CreateFlowsVaultConnectionActivecampaignApiKey {
    public enum AppId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case activecampaign = "ACTIVECAMPAIGN"
    }
}
