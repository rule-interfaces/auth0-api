public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlowsVaultConnectionMailjetUninitialized: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let appId: Auth0.CreateFlowsVaultConnectionMailjetUninitialized.AppId

        public init(name: String) {
            self.name = name
            self.appId = .mailjet
        }

        private init(name: String, appId: Auth0.CreateFlowsVaultConnectionMailjetUninitialized.AppId) {
            self.name = name
            self.appId = appId
        }
    }
}

extension Auth0.CreateFlowsVaultConnectionMailjetUninitialized.AppId {
    public var description: String { rawValue }
}

extension Auth0.CreateFlowsVaultConnectionMailjetUninitialized {
    public enum AppId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mailjet = "MAILJET"
    }
}
