public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuspiciousIPThrottlingPreLoginStage: Hashable, Sendable, JSON.Coded {
        public var maxAttempts: Int64?
        public var rate: Int64?

        public init(maxAttempts: Int64? = nil, rate: Int64? = nil) {
            self.maxAttempts = maxAttempts
            self.rate = rate
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuspiciousIPThrottlingPreUserRegistrationStage: Hashable, Sendable, JSON.Coded {
        public var maxAttempts: Int64?
        public var rate: Int64?

        public init(maxAttempts: Int64? = nil, rate: Int64? = nil) {
            self.maxAttempts = maxAttempts
            self.rate = rate
        }
    }
}
