public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NativeSocialLogin: Hashable, Sendable, JSON.Coded {
        public var apple: Auth0.NativeSocialLoginApple?
        public var facebook: Auth0.NativeSocialLoginFacebook?
        public var google: Auth0.NativeSocialLoginGoogle?

        public init(apple: Auth0.NativeSocialLoginApple? = nil, facebook: Auth0.NativeSocialLoginFacebook? = nil, google: Auth0.NativeSocialLoginGoogle? = nil) {
            self.apple = apple
            self.facebook = facebook
            self.google = google
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FedCMLogin: Hashable, Sendable, JSON.Coded {
        public var google: Auth0.FedCMLoginGoogle?

        public init(google: Auth0.FedCMLoginGoogle? = nil) {
            self.google = google
        }
    }
}
