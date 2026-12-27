public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTokenQuota: Hashable, Sendable, JSON.Coded {
        public var clientCredentials: Auth0.TokenQuotaClientCredentials

        public init(clientCredentials: Auth0.TokenQuotaClientCredentials) {
            self.clientCredentials = clientCredentials
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NativeSocialLoginPatch: Hashable, Sendable, JSON.Coded {
        public var apple: Auth0.NativeSocialLoginApplePatch?
        public var facebook: Auth0.NativeSocialLoginFacebookPatch?
        public var google: Auth0.NativeSocialLoginGooglePatch?

        public init(apple: Auth0.NativeSocialLoginApplePatch? = nil, facebook: Auth0.NativeSocialLoginFacebookPatch? = nil, google: Auth0.NativeSocialLoginGooglePatch? = nil) {
            self.apple = apple
            self.facebook = facebook
            self.google = google
        }
    }
}
