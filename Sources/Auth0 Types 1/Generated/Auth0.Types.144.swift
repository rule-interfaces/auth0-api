public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlowsVaultConnectionMailchimpUninitialized: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let appId: Auth0.CreateFlowsVaultConnectionMailchimpUninitialized.AppId

        public init(name: String) {
            self.name = name
            self.appId = .mailchimp
        }

        private init(name: String, appId: Auth0.CreateFlowsVaultConnectionMailchimpUninitialized.AppId) {
            self.name = name
            self.appId = appId
        }
    }
}

extension Auth0.CreateFlowsVaultConnectionMailchimpUninitialized.AppId {
    public var description: String { rawValue }
}

extension Auth0.CreateFlowsVaultConnectionMailchimpUninitialized {
    public enum AppId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mailchimp = "MAILCHIMP"
    }
}
