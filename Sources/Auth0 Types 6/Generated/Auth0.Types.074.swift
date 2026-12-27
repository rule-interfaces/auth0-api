public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantSettingsNullableSecurityHeaders: Hashable, Sendable, JSON.Coded {
        public var contentSecurityPolicy: Auth0.ContentSecurityPolicyConfig?
        public var xXssProtection: Auth0.XssProtectionConfig?

        public init(contentSecurityPolicy: Auth0.ContentSecurityPolicyConfig? = nil, xXssProtection: Auth0.XssProtectionConfig? = nil) {
            self.contentSecurityPolicy = contentSecurityPolicy
            self.xXssProtection = xXssProtection
        }
    }
}
