public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlowsVaultConnectionWhatsappUninitialized: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let appId: Auth0.CreateFlowsVaultConnectionWhatsappUninitialized.AppId

        public init(name: String) {
            self.name = name
            self.appId = .whatsapp
        }

        private init(name: String, appId: Auth0.CreateFlowsVaultConnectionWhatsappUninitialized.AppId) {
            self.name = name
            self.appId = appId
        }
    }
}

extension Auth0.CreateFlowsVaultConnectionWhatsappUninitialized.AppId {
    public var description: String { rawValue }
}

extension Auth0.CreateFlowsVaultConnectionWhatsappUninitialized {
    public enum AppId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case whatsapp = "WHATSAPP"
    }
}
