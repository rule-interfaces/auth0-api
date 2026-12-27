public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BreachedPasswordDetectionStage: Hashable, Sendable, JSON.Coded {
        @Named("pre-user-registration")
        public var preUserRegistration: Auth0.BreachedPasswordDetectionPreUserRegistrationStage?
        @Named("pre-change-password")
        public var preChangePassword: Auth0.BreachedPasswordDetectionPreChangePasswordStage?

        public init(preUserRegistration: Auth0.BreachedPasswordDetectionPreUserRegistrationStage? = nil, preChangePassword: Auth0.BreachedPasswordDetectionPreChangePasswordStage? = nil) {
            self.preUserRegistration = preUserRegistration
            self.preChangePassword = preChangePassword
        }
    }
}
