public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGuardianFactorPhoneTemplatesResponseContent: Hashable, Sendable, JSON.Coded {
        public var enrollmentMessage: String
        public var verificationMessage: String

        public init(enrollmentMessage: String, verificationMessage: String) {
            self.enrollmentMessage = enrollmentMessage
            self.verificationMessage = verificationMessage
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetGuardianFactorPhoneTemplatesResponseContent: Hashable, Sendable, JSON.Coded {
        public var enrollmentMessage: String
        public var verificationMessage: String

        public init(enrollmentMessage: String, verificationMessage: String) {
            self.enrollmentMessage = enrollmentMessage
            self.verificationMessage = verificationMessage
        }
    }
}
