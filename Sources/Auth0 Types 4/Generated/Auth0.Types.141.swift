public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAttributeProfileStrategyOverridesUserId: Hashable, Sendable, JSON.Coded {
        public var pingfederate: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping?
        public var ad: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping?
        public var adfs: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping?
        public var waad: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping?
        @Named("google-apps")
        public var googleApps: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping?
        public var okta: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping?
        public var oidc: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping?
        public var samlp: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping?

        public init(
            pingfederate: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping? = nil,
            ad: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping? = nil,
            adfs: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping? = nil,
            waad: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping? = nil,
            googleApps: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping? = nil,
            okta: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping? = nil,
            oidc: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping? = nil,
            samlp: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping? = nil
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
