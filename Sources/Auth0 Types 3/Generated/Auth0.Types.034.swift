public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionAuthenticationMethods: Hashable, Sendable, JSON.Coded {
        public var password: Auth0.ConnectionPasswordAuthenticationMethod?
        public var passkey: Auth0.ConnectionPasskeyAuthenticationMethod?
        public var emailOtp: Auth0.ConnectionEmailOtpAuthenticationMethod?
        public var phoneOtp: Auth0.ConnectionPhoneOtpAuthenticationMethod?

        public init(
            password: Auth0.ConnectionPasswordAuthenticationMethod? = nil,
            passkey: Auth0.ConnectionPasskeyAuthenticationMethod? = nil,
            emailOtp: Auth0.ConnectionEmailOtpAuthenticationMethod? = nil,
            phoneOtp: Auth0.ConnectionPhoneOtpAuthenticationMethod? = nil
        ) {
            self.password = password
            self.passkey = passkey
            self.emailOtp = emailOtp
            self.phoneOtp = phoneOtp
        }
    }
}
