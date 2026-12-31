public import Auth0_Types_1
public import Auth0_Types_5
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionProfileStrategyOverrides: Hashable, Sendable, JSON.Coded {
        public var pingfederate: Auth0.ConnectionProfileStrategyOverride?
        public var ad: Auth0.ConnectionProfileStrategyOverride?
        public var adfs: Auth0.ConnectionProfileStrategyOverride?
        public var waad: Auth0.ConnectionProfileStrategyOverride?
        @Named("google-apps")
        public var googleApps: Auth0.ConnectionProfileStrategyOverride?
        public var okta: Auth0.ConnectionProfileStrategyOverride?
        public var oidc: Auth0.ConnectionProfileStrategyOverride?
        public var samlp: Auth0.ConnectionProfileStrategyOverride?

        public init(
            pingfederate: Auth0.ConnectionProfileStrategyOverride? = nil,
            ad: Auth0.ConnectionProfileStrategyOverride? = nil,
            adfs: Auth0.ConnectionProfileStrategyOverride? = nil,
            waad: Auth0.ConnectionProfileStrategyOverride? = nil,
            googleApps: Auth0.ConnectionProfileStrategyOverride? = nil,
            okta: Auth0.ConnectionProfileStrategyOverride? = nil,
            oidc: Auth0.ConnectionProfileStrategyOverride? = nil,
            samlp: Auth0.ConnectionProfileStrategyOverride? = nil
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
