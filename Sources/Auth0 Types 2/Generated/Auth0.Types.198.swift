public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XssProtectionConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var mode: String?
        public var reportUri: String?

        public init(enabled: Bool? = nil, mode: String? = nil, reportUri: String? = nil) {
            self.enabled = enabled
            self.mode = mode
            self.reportUri = reportUri
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantSettingsSessionsAnonymous: Hashable, Sendable, JSON.Coded {
        public var lifetimeInMinutes: Int64?
        public var activateCookie: Bool?

        public init(lifetimeInMinutes: Int64? = nil, activateCookie: Bool? = nil) {
            self.lifetimeInMinutes = lifetimeInMinutes
            self.activateCookie = activateCookie
        }
    }
}
