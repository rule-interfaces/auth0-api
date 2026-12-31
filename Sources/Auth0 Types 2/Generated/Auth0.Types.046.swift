public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPhoneFactorSettingsResponseContent: Hashable, Sendable, JSON.Coded {
        public var otpLength: Int64
        public var otpExpirationTime: Int64

        public init(otpLength: Int64, otpExpirationTime: Int64) {
            self.otpLength = otpLength
            self.otpExpirationTime = otpExpirationTime
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetPhoneFactorSettingsResponseContent: Hashable, Sendable, JSON.Coded {
        public var otpLength: Int64
        public var otpExpirationTime: Int64

        public init(otpLength: Int64, otpExpirationTime: Int64) {
            self.otpLength = otpLength
            self.otpExpirationTime = otpExpirationTime
        }
    }
}
