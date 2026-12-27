public import Auth0_Types_1
public import Auth0_Types_4
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAttributeProfileStrategyOverrides: Hashable, Sendable, JSON.Coded {
        public var pingfederate: Auth0.UserAttributeProfileStrategyOverridesMapping?
        public var ad: Auth0.UserAttributeProfileStrategyOverridesMapping?
        public var adfs: Auth0.UserAttributeProfileStrategyOverridesMapping?
        public var waad: Auth0.UserAttributeProfileStrategyOverridesMapping?
        @Named("google-apps")
        public var googleApps: Auth0.UserAttributeProfileStrategyOverridesMapping?
        public var okta: Auth0.UserAttributeProfileStrategyOverridesMapping?
        public var oidc: Auth0.UserAttributeProfileStrategyOverridesMapping?
        public var samlp: Auth0.UserAttributeProfileStrategyOverridesMapping?

        public init(
            pingfederate: Auth0.UserAttributeProfileStrategyOverridesMapping? = nil,
            ad: Auth0.UserAttributeProfileStrategyOverridesMapping? = nil,
            adfs: Auth0.UserAttributeProfileStrategyOverridesMapping? = nil,
            waad: Auth0.UserAttributeProfileStrategyOverridesMapping? = nil,
            googleApps: Auth0.UserAttributeProfileStrategyOverridesMapping? = nil,
            okta: Auth0.UserAttributeProfileStrategyOverridesMapping? = nil,
            oidc: Auth0.UserAttributeProfileStrategyOverridesMapping? = nil,
            samlp: Auth0.UserAttributeProfileStrategyOverridesMapping? = nil
        ) {
            self.pingfederate = pingfederate
            self.ad = ad
            self.adfs = adfs
            self.waad = waad
            self.googleApps = googleApps
            self.okta = okta
            self.oidc = oidc
            self.samlp = samlp
        }
    }
}
