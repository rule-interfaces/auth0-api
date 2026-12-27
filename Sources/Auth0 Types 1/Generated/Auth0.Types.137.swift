public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlowsVaultConnectionBigqueryUninitialized: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let appId: Auth0.CreateFlowsVaultConnectionBigqueryUninitialized.AppId

        public init(name: String) {
            self.name = name
            self.appId = .bigquery
        }

        private init(name: String, appId: Auth0.CreateFlowsVaultConnectionBigqueryUninitialized.AppId) {
            self.name = name
            self.appId = appId
        }
    }
}

extension Auth0.CreateFlowsVaultConnectionBigqueryUninitialized.AppId {
    public var description: String { rawValue }
}

extension Auth0.CreateFlowsVaultConnectionBigqueryUninitialized {
    public enum AppId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bigquery = "BIGQUERY"
    }
}
