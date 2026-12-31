public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegenerateUsersRecoveryCodeResponseContent: Hashable, Sendable, JSON.Coded {
        public var recoveryCode: String?
        @Rest
        public var additional: [String: JSON]

        public init(recoveryCode: String? = nil, additional: [String: JSON] = [:]) {
            self.recoveryCode = recoveryCode
            self.additional = additional
        }
    }
}
