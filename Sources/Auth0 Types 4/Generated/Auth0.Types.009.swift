public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuspiciousIPThrottlingStage: Hashable, Sendable, JSON.Coded {
        @Named("pre-login")
        public var preLogin: Auth0.SuspiciousIPThrottlingPreLoginStage?
        @Named("pre-user-registration")
        public var preUserRegistration: Auth0.SuspiciousIPThrottlingPreUserRegistrationStage?
        @Named("pre-custom-token-exchange")
        public var preCustomTokenExchange: Auth0.SuspiciousIPThrottlingPreCustomTokenExchangeStage?

        public init(
            preLogin: Auth0.SuspiciousIPThrottlingPreLoginStage? = nil,
            preUserRegistration: Auth0.SuspiciousIPThrottlingPreUserRegistrationStage? = nil,
            preCustomTokenExchange: Auth0.SuspiciousIPThrottlingPreCustomTokenExchangeStage? = nil
        ) {
            self.preLogin = preLogin
            self.preUserRegistration = preUserRegistration
            self.preCustomTokenExchange = preCustomTokenExchange
        }
    }
}
