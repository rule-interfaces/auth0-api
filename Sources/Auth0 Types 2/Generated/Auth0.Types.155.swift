public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardianFactorSettings: Hashable, Sendable, JSON.Coded {
        public var otpLength: Int64?
        public var otpExpirationTime: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(otpLength: Int64? = nil, otpExpirationTime: Int64? = nil, additional: [String: JSON] = [:]) {
            self.otpLength = otpLength
            self.otpExpirationTime = otpExpirationTime
            self.additional = additional
        }
    }
}
