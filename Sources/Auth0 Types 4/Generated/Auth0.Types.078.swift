public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantSettingsSessions: Hashable, Sendable, JSON.Coded {
        public var oidcLogoutPromptEnabled: Bool?
        public var anonymous: Auth0.TenantSettingsSessionsAnonymous?

        public init(oidcLogoutPromptEnabled: Bool? = nil, anonymous: Auth0.TenantSettingsSessionsAnonymous? = nil) {
            self.oidcLogoutPromptEnabled = oidcLogoutPromptEnabled
            self.anonymous = anonymous
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTokenExchangeProfileResponseContent: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var tokenExchangeProfiles: [Auth0.TokenExchangeProfileResponseContent]?

        public init(next: String? = nil, tokenExchangeProfiles: [Auth0.TokenExchangeProfileResponseContent]? = nil) {
            self.next = next
            self.tokenExchangeProfiles = tokenExchangeProfiles
        }
    }
}
