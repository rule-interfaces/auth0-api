public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetGuardianSettingsResponseContent: Hashable, Sendable, JSON.Coded {
        public var displayRememberMeCheckbox: Bool
        public var rememberMeDefaultValue: Bool
        public var mfaSessionInactivityTimeout: Int64
        public var mfaSessionOverallTimeout: Int64

        public init(displayRememberMeCheckbox: Bool, rememberMeDefaultValue: Bool, mfaSessionInactivityTimeout: Int64, mfaSessionOverallTimeout: Int64) {
            self.displayRememberMeCheckbox = displayRememberMeCheckbox
            self.rememberMeDefaultValue = rememberMeDefaultValue
            self.mfaSessionInactivityTimeout = mfaSessionInactivityTimeout
            self.mfaSessionOverallTimeout = mfaSessionOverallTimeout
        }
    }
}
