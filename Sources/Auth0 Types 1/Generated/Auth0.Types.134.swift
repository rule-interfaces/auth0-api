public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlowsVaultConnectionActivecampaignUninitialized: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let appId: Auth0.CreateFlowsVaultConnectionActivecampaignUninitialized.AppId

        public init(name: String) {
            self.name = name
            self.appId = .activecampaign
        }

        private init(name: String, appId: Auth0.CreateFlowsVaultConnectionActivecampaignUninitialized.AppId) {
            self.name = name
            self.appId = appId
        }
    }
}

extension Auth0.CreateFlowsVaultConnectionActivecampaignUninitialized.AppId {
    public var description: String { rawValue }
}

extension Auth0.CreateFlowsVaultConnectionActivecampaignUninitialized {
    public enum AppId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case activecampaign = "ACTIVECAMPAIGN"
    }
}
