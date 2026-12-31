public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantSettingsGuardianPage: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var html: String?

        public init(enabled: Bool? = nil, html: String? = nil) {
            self.enabled = enabled
            self.html = html
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantSettingsErrorPage: Hashable, Sendable, JSON.Coded {
        public var html: String?
        public var showLogLink: Bool?
        public var url: String?

        public init(html: String? = nil, showLogLink: Bool? = nil, url: String? = nil) {
            self.html = html
            self.showLogLink = showLogLink
            self.url = url
        }
    }
}
