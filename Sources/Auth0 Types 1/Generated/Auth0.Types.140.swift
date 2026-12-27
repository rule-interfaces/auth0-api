public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlowsVaultConnectionGoogleSheetsUninitialized: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let appId: Auth0.CreateFlowsVaultConnectionGoogleSheetsUninitialized.AppId

        public init(name: String) {
            self.name = name
            self.appId = .googleSheets
        }

        private init(name: String, appId: Auth0.CreateFlowsVaultConnectionGoogleSheetsUninitialized.AppId) {
            self.name = name
            self.appId = appId
        }
    }
}

extension Auth0.CreateFlowsVaultConnectionGoogleSheetsUninitialized.AppId {
    public var description: String { rawValue }
}

extension Auth0.CreateFlowsVaultConnectionGoogleSheetsUninitialized {
    public enum AppId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleSheets = "GOOGLE_SHEETS"
    }
}
